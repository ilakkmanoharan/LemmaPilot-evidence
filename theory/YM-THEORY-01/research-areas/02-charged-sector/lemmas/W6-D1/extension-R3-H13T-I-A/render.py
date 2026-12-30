from pathlib import Path
import re, html, hashlib
from tempfile import TemporaryDirectory
import matplotlib
matplotlib.use("Agg")
from matplotlib.mathtext import math_to_image
from matplotlib.font_manager import FontProperties
from PIL import Image
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.pagesizes import letter
from reportlab.lib.enums import TA_CENTER
from reportlab.lib import colors
from reportlab.platypus import SimpleDocTemplate, Paragraph, Image as RI, Spacer
root=Path(__file__).resolve().parent
for n,f in [('Serif','DejaVuSerif.ttf'),('SerifBold','DejaVuSerif-Bold.ttf'),('SerifItalic','DejaVuSerif-Italic.ttf')]:
    pdfmetrics.registerFont(TTFont(n,'/usr/share/fonts/truetype/dejavu/'+f))
pdfmetrics.registerFontFamily('Serif',normal='Serif',bold='SerifBold',italic='SerifItalic',boldItalic='SerifBold')
body=ParagraphStyle('body',fontName='Serif',fontSize=10.25,leading=12.6,spaceAfter=5,allowWidows=0,allowOrphans=0)
head=ParagraphStyle('head',fontName='SerifBold',fontSize=13,leading=16,spaceBefore=7,spaceAfter=4,keepWithNext=True,textColor=colors.HexColor('#203B55'))
title=ParagraphStyle('title',fontName='SerifBold',fontSize=19,leading=23,spaceAfter=9,alignment=TA_CENTER,textColor=colors.HexColor('#203B55'))
meta=ParagraphStyle('meta',fontName='Serif',fontSize=10,leading=15,spaceAfter=10,alignment=TA_CENTER)
def render(src,dst,tmp):
    raw=src.read_text()
    _,m,content=raw.split('---',2)
    t=re.search(r'^title: "(.*)"$',m,re.M)[1]
    a=re.search(r'^author: "(.*)"$',m,re.M)[1]
    story=[Paragraph(html.escape(t),title),Paragraph(html.escape(a)+'<br/>30 December 2026 | W6-D1.R3.H13T-I-A',meta)]
    def mathpic(s,inline):
        s=' '.join(s.split())
        s=re.sub(r'\\le(?![a-zA-Z])',r'\\leq',s)
        s=re.sub(r'\\ge(?![a-zA-Z])',r'\\geq',s)
        s=s.replace(r'\|',r'\Vert ').replace(r'\lceil',r'\lceil').replace(r'\rceil',r'\rceil')
        # Match source notation using MathText's supported roman operator names.
        s=s.replace(r'\rm gauge',r'\mathrm{gauge}')
        s=s.replace(r"\Big","").replace(r"\big","").replace(r"\mathcal D",r"\mathcal{D}")
        key=hashlib.sha256((s+str(inline)).encode()).hexdigest()
        p=tmp/(key+'.png')
        if not p.exists(): math_to_image('$'+s+'$',p,prop=FontProperties(size=10 if inline else 12),dpi=220,format='png')
        with Image.open(p) as im: w,h=im.size
        w*=72/220; h*=72/220
        if inline:
            if h>13: w*=13/h;h=13
            if w>440: raise ValueError('inline too long: '+s)
            return f'<img src="{p}" width="{w:.2f}" height="{h:.2f}" valign="middle"/>'
        if w>475:h*=475/w;w=475
        return RI(str(p),width=w,height=h,hAlign='CENTER')
    def inline(s):
        out=[]
        for x in re.split(r'(\$[^$]+\$)',s):
            if x.startswith('$') and x.endswith('$'):out.append(mathpic(x[1:-1],True));continue
            x=html.escape(x)
            x=re.sub(r'\[([^]]+)\]\((https?://[^)]+)\)',r'<link href="\2" color="#195C88">\1</link>',x)
            x=re.sub(r'\*\*([^*]+)\*\*',r'<b>\1</b>',x)
            out.append(x)
        return ''.join(out)
    for x in re.split(r'(\$\$[^$]+\$\$)',content,flags=re.S):
        if x.startswith('$$') and x.endswith('$$'):
            story.extend([Spacer(1,3),mathpic(x[2:-2],False),Spacer(1,4)])
        else:
            for p in re.split(r'\n\s*\n',x.strip()):
                if not p.strip():continue
                p=' '.join(p.strip().splitlines())
                if p.startswith('## '):story.append(Paragraph(inline(p[3:]),head))
                else:story.append(Paragraph(inline(p),body))
    def footer(canvas, doc):
        canvas.setStrokeColor(colors.HexColor('#B6C1CC'));canvas.line(55,43,557,43)
        canvas.setFont('Serif',8);canvas.setFillColor(colors.HexColor('#46566b'))
        canvas.drawString(55,30,'W6-D1.R3.H13T-I-A | finite analytic result | review pending')
        canvas.drawRightString(557,30,str(doc.page))
    SimpleDocTemplate(str(dst),pagesize=letter,rightMargin=55,leftMargin=55,topMargin=43,bottomMargin=49,title=t,author=a).build(story,onFirstPage=footer,onLaterPages=footer)
with TemporaryDirectory() as t:
    for src in [root/'manuscript.md', *sorted((root/'companion').glob('*.md'))]:
        if src.exists() and not src.stem.endswith('-VERIFICATION'): render(src,root/'pdf'/f'{src.stem}.pdf',Path(t))
