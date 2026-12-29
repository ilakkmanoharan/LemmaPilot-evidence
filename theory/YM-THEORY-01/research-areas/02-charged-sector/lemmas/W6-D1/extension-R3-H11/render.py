from pathlib import Path
import re, hashlib, html, textwrap
import matplotlib
matplotlib.use("Agg")
from matplotlib.mathtext import math_to_image
from matplotlib.font_manager import FontProperties
from PIL import Image
from reportlab.lib import colors
from reportlab.lib.enums import TA_CENTER
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.units import inch
from reportlab.lib.pagesizes import letter
from reportlab.platypus import SimpleDocTemplate, Paragraph, Image as RLImage, Spacer, KeepTogether
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
root=Path(__file__).parent
cache=Path(__file__).parent.parent/'math-cache';cache.mkdir(exist_ok=True)
font='/usr/share/fonts/truetype/dejavu/DejaVuSerif.ttf'
pdfmetrics.registerFont(TTFont('LocalSerif',font))
pdfmetrics.registerFont(TTFont('LocalSerifBold','/usr/share/fonts/truetype/dejavu/DejaVuSerif-Bold.ttf'))
pdfmetrics.registerFontFamily('LocalSerif',normal='LocalSerif',bold='LocalSerifBold',italic='LocalSerif',boldItalic='LocalSerifBold')
styles=getSampleStyleSheet()
styles.add(ParagraphStyle(name='BodyLocal',fontName='LocalSerif',fontSize=10,leading=17,spaceAfter=6,allowWidows=0,allowOrphans=0))
styles.add(ParagraphStyle(name='HeadingLocal',fontName='LocalSerifBold',fontSize=13,leading=17,spaceBefore=12,spaceAfter=6,keepWithNext=True,textColor=colors.HexColor('#132C46')))
styles.add(ParagraphStyle(name='TitleLocal',fontName='LocalSerifBold',fontSize=19,leading=24,spaceAfter=10,alignment=TA_CENTER,textColor=colors.HexColor('#132C46')))
styles.add(ParagraphStyle(name='MetaLocal',fontName='LocalSerif',fontSize=9,leading=13,spaceAfter=8,alignment=TA_CENTER,textColor=colors.HexColor('#454545')))
fallback=[]
def mathpic(s,inline):
    orig=s
    s=re.sub(r'\\le(?![a-zA-Z])',r'\\leq',s)
    s=re.sub(r'\\ge(?![a-zA-Z])',r'\\geq',s)
    s=' '.join(s.split()); s=s.replace(r'\operatorname{Re}',r'\mathrm{Re}').replace(r'\operatorname{Tr}',r'\mathrm{Tr}'); s=s.replace(r'\tfrac12',r'\frac{1}{2}').replace(r'\|',r'\Vert ').replace(r'\operatorname{Var}',r'\mathrm{Var}')
    key=hashlib.sha256(s.encode()).hexdigest()[:20]+('.i' if inline else '.d')
    dst=cache/(key+'.png')
    try:
        if not dst.exists():math_to_image('$'+s+'$',dst,prop=FontProperties(size=10 if inline else 12),dpi=220,format='png',color='#101922')
        with Image.open(dst) as im:w,h=im.size
        w*=72/220;h*=72/220
        if inline:
            if w>480:raise ValueError('inline equation too long')
            if h>13.5:w*=13.5/h;h=13.5
            return '<img src="'+str(dst)+'" width="'+str(w)+'" height="'+str(h)+'" valign="middle"/>'
        if w>460:h*=460/w;w=460
        return RLImage(str(dst),width=w,height=h,hAlign='CENTER')
    except Exception as e:
        fallback.append((orig,str(e).splitlines()[-1]))
        if inline:return '<font name="Courier">'+html.escape(orig)+'</font>'
        return Paragraph(html.escape(orig),styles['BodyLocal'])
def inline(s):
    parts=re.split(r'(\$[^$]+\$)',s)
    out=[]
    for part in parts:
        if part.startswith('$') and part.endswith('$'):out.append(mathpic(part[1:-1],True));continue
        part=html.escape(part)
        part=re.sub(r'\[([^]]+)\]\((https?://[^)]+)\)', r'<link href="\2" color="#195C88">\1</link>',part)
        part=re.sub(r'\*\*([^*]+)\*\*',r'<b>\1</b>',part)
        part=re.sub(r'\*([^*]+)\*',r'<i>\1</i>',part)
        part=re.sub(r'`([^`]+)`',r'<font name="Courier">\1</font>',part)
        out.append(part)
    return ''.join(out)
def footer(canvas,doc):
    canvas.setStrokeColor(colors.HexColor('#B6C1CC'));canvas.line(55,42,557,42);canvas.setFont('LocalSerif',8);canvas.setFillColor(colors.HexColor('#44566B'))
    canvas.drawString(55,30,'W6-D1.R3.H11 | analytic finite-volume study | 29 Dec 2026')
    canvas.drawRightString(557,30,str(doc.page))
def make(src,dst):
    styles['BodyLocal'].fontSize=10.5 if src.parent.name=='companion' else 10
    styles['BodyLocal'].leading=17 if src.parent.name=='companion' else 16
    styles['BodyLocal'].spaceAfter=7 if src.parent.name=='companion' else 6
    raw=src.read_text()
    _,meta,body=raw.split('---',2)
    title=re.search(r'^title: "(.*)"$',meta,re.M).group(1)
    author=re.search(r'^author: "(.*)"$',meta,re.M).group(1)
    story=[Paragraph(html.escape(title),styles['TitleLocal']),Paragraph(html.escape(author)+'<br/>Independent Researcher, Naperville, Illinois, USA | ORCID 0009-0008-8073-5416<br/>29 December 2026',styles['MetaLocal'])]
    content=re.split(r'(\$\$[^$]+\$\$)',body,flags=re.S)
    for part in content:
        if part.startswith('$$') and part.endswith('$$'):
            story.extend([Spacer(1,4),mathpic(part[2:-2].strip(),False),Spacer(1,5)])
            continue
        for para in re.split(r'\n\s*\n',part.strip()):
            if not para.strip():continue
            lines=para.strip().splitlines()
            for line in lines:
                if line.startswith('## '):story.append(Paragraph(inline(line[3:]),styles['HeadingLocal']))
                elif line.startswith('- '):story.append(Paragraph('• '+inline(line[2:]),styles['BodyLocal']))
                else:story.append(Paragraph(inline(line),styles['BodyLocal']))
    doc=SimpleDocTemplate(str(dst),pagesize=letter,rightMargin=55,leftMargin=55,topMargin=48,bottomMargin=50,title=title,author=author)
    doc.build(story,onFirstPage=footer,onLaterPages=footer)
for src in [root/'manuscript.md',root/'companion/fixed-cycle-character.md',root/'companion/restoration-budget.md']:
 if src.exists(): make(src,root/'pdf'/f'{src.stem}.pdf')
print('math fallback',len(fallback),fallback[:20])
