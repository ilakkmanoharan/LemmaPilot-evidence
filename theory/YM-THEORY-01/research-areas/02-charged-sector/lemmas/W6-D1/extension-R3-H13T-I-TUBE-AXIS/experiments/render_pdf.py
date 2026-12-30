from pathlib import Path
from xml.sax.saxutils import escape
from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer
from reportlab.lib.styles import getSampleStyleSheet,ParagraphStyle
from reportlab.lib.enums import TA_LEFT
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib import colors
root=Path(__file__).resolve().parents[1]
for n,f in [('DejaVu','DejaVuSerif.ttf'),('DejaVuBold','DejaVuSerif-Bold.ttf')]:
 pdfmetrics.registerFont(TTFont(n,'/usr/share/fonts/truetype/dejavu/'+f))
styles={'title':ParagraphStyle('title',fontName='DejaVuBold',fontSize=19,leading=24,spaceAfter=16,textColor=colors.HexColor('#172b43')),
'h':ParagraphStyle('h',fontName='DejaVuBold',fontSize=13,leading=17,spaceBefore=11,spaceAfter=6,keepWithNext=True,textColor=colors.HexColor('#172b43')),
'body':ParagraphStyle('body',fontName='DejaVu',fontSize=10,leading=15,spaceAfter=8,alignment=TA_LEFT,allowWidows=0,allowOrphans=0)}
def render(src,dst):
 story=[]
 for para in src.read_text().strip().split('\n\n'):
  para=para.strip()
  if not para: continue
  if para.startswith('## '): k='h'; text=para[3:]
  elif para.startswith('# '): k='title'; text=para[2:]
  else: k='body'; text=para
  story.append(Paragraph(escape(text.replace('\n',' ')),styles[k]))
 def footer(c,d):
  c.setFont('DejaVu',8); c.setFillColor(colors.HexColor('#526478')); c.drawString(48,32,'W6-D1.R3.H13T-I-TUBE-AXIS  |  v0.1  |  finite analytic scope'); c.drawRightString(564,32,str(d.page))
 doc=SimpleDocTemplate(str(dst),pagesize=(612,792),rightMargin=48,leftMargin=48,topMargin=48,bottomMargin=52,title=src.read_text().splitlines()[0][2:],author='Ilakkuvaselvi Manoharan',invariant=1)
 doc.build(story,onFirstPage=footer,onLaterPages=footer)
for p in [root/'manuscript.md',*sorted((root/'companion').glob('*.md'))]:render(p,root/'pdf'/(p.stem+'.pdf'))
