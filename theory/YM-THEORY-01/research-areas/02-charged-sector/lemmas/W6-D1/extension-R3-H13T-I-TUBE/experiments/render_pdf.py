import sys,re,html
from reportlab.pdfgen import canvas
from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.colors import HexColor
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.pagesizes import letter
for n, f in [('D','DejaVuSans.ttf'),('DB','DejaVuSans-Bold.ttf')]:
 pdfmetrics.registerFont(TTFont(n,'/usr/share/fonts/truetype/dejavu/'+f))
pdfmetrics.registerFontFamily('D',normal='D',bold='DB',italic='D',boldItalic='DB')
s=ParagraphStyle('body',fontName='D',fontSize=9.4,leading=13.2,spaceAfter=8,splitLongWords=True)
h=ParagraphStyle('head',parent=s,fontName='DB',fontSize=15.5,leading=20,spaceAfter=12,textColor=HexColor('#16344c'))
sub=ParagraphStyle('sub',parent=s,fontName='DB',fontSize=11.5,leading=15,spaceBefore=6)
def page(c,d):
 c.setFont('D',8);c.drawString(46,27,'Finite analytic research | Review candidate');c.drawRightString(566,27,str(d.page))
story=[]
for chunk in re.split(r'\n\s*\n',open(sys.argv[1]).read().strip()):
 if not chunk:continue
 if chunk.startswith('# '):
  lines=chunk.splitlines();story.append(Paragraph(html.escape(lines[0][2:]),h))
  if len(lines)>1:story.append(Paragraph('<br/>'.join(html.escape(l) for l in lines[1:]),s))
 elif chunk.startswith('## '):story.append(Paragraph(html.escape(chunk[3:]),sub))
 else:
  t=html.escape(chunk.replace('\n',' '))
  t=re.sub(r'\*\*(.*?)\*\*',r'<b>\1</b>',t)
  story.append(Paragraph(t,s))
SimpleDocTemplate(sys.argv[2],pagesize=letter,leftMargin=46,rightMargin=46,topMargin=47,bottomMargin=45,title='Wilson midpoint finite research verification',author='Ilakkuvaselvi Manoharan (AI-assisted)').build(story,onFirstPage=page,onLaterPages=page)
