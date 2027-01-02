from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, KeepTogether
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.enums import TA_LEFT
from reportlab.lib import colors
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.pagesizes import letter
from xml.sax.saxutils import escape
from pathlib import Path
import re
root=Path(__file__).resolve().parent
for name,fn in [('DejaVu','DejaVuSerif.ttf'),('DejaVuBold','DejaVuSerif-Bold.ttf'),('DejaVuSans','DejaVuSans.ttf')]:
    pdfmetrics.registerFont(TTFont(name,'/usr/share/fonts/truetype/dejavu/'+fn))
ink=colors.HexColor('#17263A')
styles={
 'title':ParagraphStyle('title',fontName='DejaVuBold',fontSize=19,leading=25,spaceAfter=13,textColor=ink),
 'h':ParagraphStyle('h',fontName='DejaVuBold',fontSize=13,leading=17,spaceBefore=13,spaceAfter=7,textColor=ink,keepWithNext=True),
 'body':ParagraphStyle('body',fontName='DejaVu',fontSize=10,leading=15,spaceAfter=9,textColor=colors.HexColor('#252B33'),splitLongWords=True),
 'eq':ParagraphStyle('eq',fontName='DejaVuSans',fontSize=9.2,leading=14,spaceAfter=5,leftIndent=18,textColor=colors.HexColor('#243C53'),splitLongWords=True)
}
def clean(t):
    t=re.sub(r'\[([^\]]+)\]\(([^)]+)\)',r'\1 (\2)',t)
    t=t.replace('**','').replace('`','')
    return escape(t)
story=[]
for line in (root/'manuscript.md').read_text().splitlines():
    if not line.strip(): continue
    if line.startswith('# '): story.append(Paragraph(clean(line[2:]),styles['title']))
    elif line.startswith('## '): story.append(Paragraph(clean(line[3:]),styles['h']))
    elif line.startswith('    '): story.append(Paragraph(clean(line.strip()),styles['eq']))
    else: story.append(Paragraph(clean(line),styles['body']))
def footer(c,d):
    c.setStrokeColor(colors.HexColor('#D5DDE5'))
    c.line(48,44,564,44)
    c.setFont('DejaVuSans',8)
    c.setFillColor(colors.HexColor('#576777'))
    c.drawString(48,31,'QICM-R01  •  v0.1  •  Technical note, human review pending')
    c.drawRightString(564,31,str(d.page))
doc=SimpleDocTemplate(str(root/'Research_Paper.pdf'),pagesize=letter,rightMargin=48,leftMargin=48,topMargin=43,bottomMargin=60,
 title='Two-path coherence and a likelihood-to-affinity interface',author='Research direction: Ilakkuvaselvi Manoharan; AI-assisted technical note')
doc.build(story,onFirstPage=footer,onLaterPages=footer)
