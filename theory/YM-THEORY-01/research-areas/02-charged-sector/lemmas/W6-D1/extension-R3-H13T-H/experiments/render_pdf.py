from pathlib import Path
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib import colors
from reportlab.lib.enums import TA_LEFT
from reportlab.lib.pagesizes import letter
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from xml.sax.saxutils import escape
pdfmetrics.registerFont(TTFont('DejaVu','/usr/share/fonts/truetype/dejavu/DejaVuSerif.ttf'))
pdfmetrics.registerFont(TTFont('DejaVuBold','/usr/share/fonts/truetype/dejavu/DejaVuSerif-Bold.ttf'))
styles={}
for key,size,lead,space,font,color in [('title',17,22,12,'DejaVuBold','#142a45'),('heading',12,16,7,'DejaVuBold','#142a45'),('body',10,15,8,'DejaVu','#202020')]:
    styles[key]=ParagraphStyle(key,fontName=font,fontSize=size,leading=lead,spaceAfter=space, textColor=colors.HexColor(color),splitLongWords=1,keepWithNext=(key in ("title","heading")))
def page(c,d):
    c.setFont('DejaVu',8);c.setFillColor(colors.HexColor('#49586b'))
    c.drawString(54,30,'W6-D1 / H13T-H  •  finite analytic research')
    c.drawRightString(558,30,str(d.page))
for source,out in [('manuscript.md','pdf/manuscript.pdf'),('companion/sector-bridge.md','companion/sector-bridge.pdf'),('companion/prefix-budget.md','companion/prefix-budget.pdf')]:
    if not Path(source).exists(): continue
    txt=Path(source).read_text(); story=[]
    for p in txt.split('\n\n'):
        p=p.strip()
        if not p:continue
        kind='title' if p.startswith('# ') else 'heading' if p.startswith('## ') else 'body'
        if kind!='body':p=p.split(' ',1)[1]
        story.append(Paragraph(escape(p.replace('\n',' ')),styles[kind]))
    doc=SimpleDocTemplate(out,pagesize=letter,rightMargin=54,leftMargin=54,topMargin=50,bottomMargin=52,author='Ilakkuvaselvi Manoharan',title=txt.splitlines()[0][2:])
    doc.build(story,onFirstPage=page,onLaterPages=page)
