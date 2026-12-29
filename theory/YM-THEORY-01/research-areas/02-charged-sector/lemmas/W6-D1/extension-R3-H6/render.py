import sys,json,subprocess,html,hashlib,re,os
from pathlib import Path
from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer,Image,KeepTogether
from reportlab.lib.styles import getSampleStyleSheet,ParagraphStyle
from reportlab.lib.enums import TA_CENTER
from reportlab.lib import colors
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from matplotlib.mathtext import math_to_image
from PIL import Image as PILImage
from matplotlib.font_manager import FontProperties
for n,f in [('DV','DejaVuSerif.ttf'),('DV-B','DejaVuSerif-Bold.ttf'),('DV-I','DejaVuSerif-Italic.ttf'),('DVS','DejaVuSans.ttf'),('DVS-B','DejaVuSans-Bold.ttf')]: pdfmetrics.registerFont(TTFont(n,'/usr/share/fonts/truetype/dejavu/'+f))
pdfmetrics.registerFontFamily('DV',normal='DV',bold='DV-B',italic='DV-I',boldItalic='DV-B')
root=Path(__file__).parent; cache=root/'mathcache';cache.mkdir(exist_ok=True)
styles={
 'title':ParagraphStyle('Title',fontName='DVS-B',fontSize=20,leading=25,textColor=colors.HexColor('#16354a'),spaceAfter=14),
 'meta':ParagraphStyle('Meta',fontName='DVS',fontSize=9.5,leading=14,textColor=colors.HexColor('#465c6e'),spaceAfter=6),
 'h':ParagraphStyle('Header',fontName='DVS-B',fontSize=13,leading=17,textColor=colors.HexColor('#16354a'),spaceBefore=9,spaceAfter=4,keepWithNext=True),
 'p':ParagraphStyle('Body',fontName='DV',fontSize=9.7,leading=12.7,spaceAfter=5,allowWidows=0,allowOrphans=0),
 'li':ParagraphStyle('List',fontName='DV',fontSize=10,leading=14,leftIndent=12,firstLineIndent=-8,spaceAfter=5),
}
def formula(s,display):
    src=re.sub(r'\\le(?![a-zA-Z])',r'\\leq',s);src=re.sub(r'\\ge(?![a-zA-Z])',r'\\geq',src);src=src.replace(r'\tfrac',r'\frac').replace(r'\bigl','').replace(r'\bigr','').replace(r'\quad',r'\;').replace(r'\cong',r'\simeq').replace(r'\operatorname',r'\mathrm')
    src=src.replace(r'\frac{15}4',r'\frac{15}{4}').replace(r'\|',r'\Vert ').replace(r'\mathrm{ang}',r'\mathrm{ang}')
    sz=11.5 if display else 10; p=cache/(hashlib.sha256((src+str(sz)).encode()).hexdigest()+'.png')
    try:
        if not p.exists(): math_to_image('$'+src+'$',str(p),prop=FontProperties(size=sz),dpi=220,format='png',color='#17222d')
        with PILImage.open(p) as im: w,h=im.size
        w*=72/220;h*=72/220
        if w>480: h*=480/w;w=480
        if display: return Image(str(p),width=w,height=h,hAlign='CENTER')
        return f'<img src="{p}" width="{w:.2f}" height="{h:.2f}" valign="middle"/>'
    except Exception as ex:
        print('FORMULA_FALLBACK',s,str(ex)[:100]); out=html.escape(s)
        return Paragraph(out,styles['p']) if display else out

def inline(xs):
    out=[]
    for x in xs:
        t=x['t']; c=x.get('c')
        if t=='Str': out.append(html.escape(c))
        elif t in ['Space','SoftBreak','LineBreak']: out.append(' ')
        elif t=='Math': out.append(formula(c[1],False))
        elif t in ['Strong','Emph']: tag='b' if t=='Strong' else 'i';out.append(f'<{tag}>'+inline(c)+f'</{tag}>')
        elif t=='Code': out.append('<font name="DVS">'+html.escape(c[1])+'</font>')
        elif t=='Link': out.append('<link href="'+html.escape(c[2][0],quote=True)+'" color="#175b85">'+inline(c[1])+'</link>')
        else: print('SKIP', t)
    return ''.join(out)
def meta(doc,key):
    a=doc['meta'][key];return inline(a['c'])
def render(src,out):
    doc=json.loads(subprocess.check_output(['pandoc',str(src),'-t','json'])); story=[Paragraph(meta(doc,'title'),styles['title']),Paragraph(meta(doc,'author'),styles['meta']),Paragraph(meta(doc,'date'),styles['meta']),Spacer(1,8)]
    for b in doc['blocks']:
        t,c=b['t'],b['c']
        if t=='Header': story.append(Paragraph(inline(c[2]),styles['h']))
        elif t in ['Para','Plain']:
            pending=[]
            for q in c:
                if q['t']=='Math' and q['c'][0]['t']=='DisplayMath':
                    if pending and inline(pending).strip(): story.append(Paragraph(inline(pending),styles['p']))
                    pending=[];story.extend([Spacer(1,2),formula(q['c'][1],True),Spacer(1,5)])
                else: pending.append(q)
            if pending and inline(pending).strip(): story.append(Paragraph(inline(pending),styles['p']))
        elif t=='BulletList':
            for item in c:
                for x in item:
                    if x['t'] in ['Plain','Para']: story.append(Paragraph('• '+inline(x['c']),styles['li']))
        else: print('BLOCK_SKIP',t)
    def footer(canvas,doc):
        canvas.setStrokeColor(colors.HexColor('#b5cbd8'));canvas.line(54,46,558,46);canvas.setFont('DVS',8);canvas.setFillColor(colors.HexColor('#536579'));canvas.drawString(54,33,'W6-D1.R3.H6  |  Conditional analytic research');canvas.drawRightString(558,33,str(doc.page))
    SimpleDocTemplate(str(out),pagesize=(612,792),leftMargin=54,rightMargin=54,topMargin=48,bottomMargin=56).build(story,onFirstPage=footer,onLaterPages=footer)
for src in [root/'manuscript.md',root/'companion/radial.md']:render(src,root/'pdf'/f'{src.stem}.pdf')
