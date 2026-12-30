import re
from pathlib import Path
from xml.sax.saxutils import escape
from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer
from reportlab.lib.styles import ParagraphStyle
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib import colors
root=Path(__file__).resolve().parents[1]
for n,f in [('DV','DejaVuSerif.ttf'),('DVB','DejaVuSerif-Bold.ttf')]:
 pdfmetrics.registerFont(TTFont(n,'/usr/share/fonts/truetype/dejavu/'+f))
styles={'title':ParagraphStyle('title',fontName='DVB',fontSize=19,leading=24,spaceAfter=13,textColor=colors.HexColor('#172b43')),
'h':ParagraphStyle('h',fontName='DVB',fontSize=13,leading=17,spaceBefore=10,spaceAfter=6,keepWithNext=True,textColor=colors.HexColor('#172b43')),
'body':ParagraphStyle('body',fontName='DV',fontSize=10,leading=15,spaceAfter=8,allowWidows=0,allowOrphans=0)}
subs={r'\lfloor':'⌊',r'\rfloor':'⌋',r'\times':'×',r'\le':'≤',r'\ge':'≥',r'\min':'min',r'\max':'max',r'\sum':'∑',r'\lambda':'λ',r'\to':'→',r'\beta':'β',r'\pi':'π',r'\int':'∫',r'\sin':'sin',r'\log':'log',r'\Pr':'Pr',r'\mathbb E':'E',r'\eta':'η',r'\infty':'∞',r'\Omega':'Ω',r'\|(I-H_c)n\|':'‖(I−H_c)n‖',r'\|q-q\'':'‖q−q',r'\|':'‖',r'\{':'{',r'\}':'}'}
def clean(s):
 s=re.sub(r'\[([^\]]+)\]\((https?://[^)]+)\)',r'\1 (\2)',s)
 s=s.replace('**','').replace('$','')
 s=re.sub(r'\\(?:mathrm|text)\{([^}]+)\}',r'\1',s)
 for k,v in sorted(subs.items(),key=lambda t:-len(t[0])):s=s.replace(k,v)
 s=s.replace('\\in','∈').replace('\\mid',' | ').replace('\\,',' ').replace('\\;',' ').replace('\\quad','  ')
 return s
def render(src,dst):
 story=[]
 sections=src.read_text().strip().split('\n\n')
 for i,para in enumerate(sections):
  para=para.strip()
  if para=='# Title':continue
  if i==1:k='title';txt=para
  elif para.startswith('# '):k='h';txt=para[2:]
  else:k='body';txt=para
  txt=clean(txt)
  story.append(Paragraph(escape(txt).replace('\n','<br/>'),styles[k]))
 def footer(c,d):
  c.setFont('DV',8);c.setFillColor(colors.HexColor('#526478'));c.drawString(48,32,'W6-D1  |  Local occupation  |  conditional finite scope'); c.drawRightString(564,32,str(d.page))
 doc=SimpleDocTemplate(str(dst),pagesize=(612,792),rightMargin=48,leftMargin=48,topMargin=48,bottomMargin=52,title=sections[1],author='Ilakkuvaselvi Manoharan',invariant=1)
 doc.build(story,onFirstPage=footer,onLaterPages=footer)
for p in [root/'manuscript.md',*sorted((root/'papers').glob('*.md'))]:render(p,root/'pdf'/(p.stem+'.pdf'))
