"""Render editable markdown to PDF using Pandoc AST + ReportLab; mathtext for formula glyphs."""
import json, subprocess, pathlib, tempfile, html, re, io
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Image, Table, TableStyle, KeepTogether
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib import colors
from reportlab.lib.pagesizes import letter
from reportlab.lib.enums import TA_CENTER
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
import matplotlib
matplotlib.use('Agg')
from matplotlib.mathtext import math_to_image
from matplotlib.font_manager import FontProperties
from PIL import Image as PILImage

root=pathlib.Path(__file__).resolve().parent.parent
for name,file in [('DSerif','DejaVuSerif.ttf'),('DSerifBold','DejaVuSerif-Bold.ttf'),('DSerifItalic','DejaVuSerif-Italic.ttf'),('DMono','DejaVuSansMono.ttf')]:
    pdfmetrics.registerFont(TTFont(name,'/usr/share/fonts/truetype/dejavu/'+file))
pdfmetrics.registerFontFamily('DSerif',normal='DSerif',bold='DSerifBold',italic='DSerifItalic',boldItalic='DSerifBold')
st=getSampleStyleSheet()
base=ParagraphStyle('B',fontName='DSerif',fontSize=10,leading=14,autoLeading='max',spaceAfter=4,textColor=colors.HexColor('#202833'))
title=ParagraphStyle('Title',parent=base,fontName='DSerifBold',fontSize=21,leading=25,spaceAfter=12)
h1=ParagraphStyle('H',parent=base,fontName='DSerifBold',fontSize=13.5,leading=18,spaceBefore=8,spaceAfter=5,keepWithNext=True,textColor=colors.HexColor('#17354e'))
small=ParagraphStyle('S',parent=base,fontSize=9,leading=13,spaceAfter=4)
with tempfile.TemporaryDirectory() as tmp:
    tmp=pathlib.Path(tmp)
    seq=0
    def math_image(s,display=False):
        global seq
        # mathtext uses a subset of LaTeX; normalize spacing macros.
        s=' '.join(s.split()).replace(r'\tfrac',r'\frac').replace(r'\mathbin{++}',r'\,++\,').replace(r'\frac12',r'\frac{1}{2}').replace(r'\Box_g',r'\mathrm{Box}_g').replace(r'\|',r'\Vert ')
        s=re.sub(r'\\(mathbb|mathrm|mathcal|mathbf|sqrt)\s*([A-Za-z0-9])',r'\\\1{\2}',s)
        s=re.sub(r'\\le(?![A-Za-z])',r'\\leq ',s); s=re.sub(r'\\ge(?![A-Za-z])',r'\\geq ',s)
        s=s.replace(r'\sqrt\eta',r'\sqrt{\eta}').replace(r'\Box',r'\mathrm{Box}')
        seq+=1
        p=tmp/f'm{seq}.png'
        fs=13 if display else 10.5
        try:
            math_to_image('$'+s+'$',str(p),prop=FontProperties(size=fs),dpi=240,color='#172b42')
            w,h=PILImage.open(p).size; w=w*72/240; h=h*72/240
            k=min(1,470/w)
            if display: return Image(str(p),width=w*k,height=h*k)
            return f'<img src="{p}" width="{w*k:.2f}" height="{h*k:.2f}" valign="middle"/>'
        except Exception as e:
            print('MATH FALLBACK',s,str(e))
            if display: return Paragraph(html.escape(s),base)
            return html.escape(s)
    def spans(xs):
        out=[]
        for x in xs:
            t=x['t']; c=x.get('c')
            if t=='Str': out.append(html.escape(c))
            elif t in ('Space','SoftBreak'): out.append(' ')
            elif t=='LineBreak': out.append('<br/>')
            elif t=='Strong': out.append('<b>'+spans(c)+'</b>')
            elif t=='Emph': out.append('<i>'+spans(c)+'</i>')
            elif t=='Code': out.append('<font name="DMono" size="9">'+html.escape(c[1])+'</font>')
            elif t=='Math': out.append(math_image(c[1]))
            elif t=='Link': out.append('<a href="'+html.escape(c[2][0],quote=True)+'" color="#175b86">'+spans(c[1])+'</a>')
            else: out.append(html.escape(str(c) if c else ''))
        return ''.join(out)
    def meta(m,k): return spans(m[k]['c']) if m[k]['t']=='MetaInlines' else ('; '.join(spans(a['c']) for a in m[k]['c']) if m[k]['t']=='MetaList' else str(m[k]['c']))
    def simple_cell(cell):
        blocks=cell[-1]
        return Paragraph(' '.join(spans(b['c']) for b in blocks if b['t'] in ('Plain','Para')),small)
    def process_block(b):
        t,c=b['t'],b.get('c')
        if t=='CodeBlock': return [Paragraph(html.escape(c[1]),small)]
        if t=='Header': return [Paragraph(spans(c[2]),h1)]
        if t in ('Para','Plain'):
            if len(c)==1 and c[0]['t']=='Math' and c[0]['c'][0]['t']=='DisplayMath':
                im=math_image(c[0]['c'][1],True)
                if isinstance(im,Image): im.hAlign='CENTER'
                return [Spacer(1,4),im,Spacer(1,7)]
            return [Paragraph(spans(c),base)]
        if t=='BulletList':
            return [Paragraph('• '+spans(x['c']),base) for item in c for x in item if x['t'] in ('Plain','Para')]
        if t=='OrderedList':
            return [Paragraph(str(i)+'. '+spans(x['c']),base) for i,item in enumerate(c[1],c[0][0]) for x in item if x['t'] in ('Plain','Para')]
        if t=='Table':
            rows=[]
            for row in c[3][1]: rows.append([simple_cell(ce) for ce in row[1]])
            for body in c[4]:
                for row in body[2]+body[3]: rows.append([simple_cell(ce) for ce in row[1]])
            tab=Table(rows,colWidths=[150]*len(rows[0]),repeatRows=1,hAlign='LEFT')
            tab.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),colors.HexColor('#e5edf3')),('LINEBELOW',(0,0),(-1,0),.5,colors.HexColor('#8193a2')),('VALIGN',(0,0),(-1,-1),'TOP'),('ROWBACKGROUNDS',(0,1),(-1,-1),[colors.white,colors.HexColor('#f5f7fa')]),('BOTTOMPADDING',(0,0),(-1,-1),5)]))
            return [tab,Spacer(1,8)]
        raise ValueError((t,c))
    def footer(c,d):
        c.setFont('DSerif',8);c.setFillColor(colors.HexColor('#657180'))
        c.drawString(49,27,'CSBAD-E | Research preprint | 2026-12-28')
        c.drawRightString(563,27,str(d.page))
    for source in [root/'manuscript.md']:
        ast=json.loads(subprocess.check_output(['pandoc','-f','markdown','-t','json',str(source)]))
        m=ast['meta']; story=[Paragraph(meta(m,'title'),title),Paragraph(meta(m,'author'),base),Paragraph(meta(m,'date'),small),Spacer(1,8)]
        for b in ast['blocks']: story.extend(process_block(b))
        dest=source.parent/'Research_Paper.pdf'
        d=SimpleDocTemplate(str(dest),pagesize=letter,rightMargin=50,leftMargin=50,topMargin=48,bottomMargin=45,title=meta(m,'title'),author='Ilakkuvaselvi Manoharan')
        d.build(story,onFirstPage=footer,onLaterPages=footer)
        print(dest)
