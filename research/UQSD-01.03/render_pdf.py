from pathlib import Path
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, KeepTogether
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib import colors
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from html import escape
root=Path(__file__).parent
for name,file in [('DV','DejaVuSans.ttf'),('DVB','DejaVuSans-Bold.ttf')]:
    pdfmetrics.registerFont(TTFont(name,'/usr/share/fonts/truetype/dejavu/'+file))
body=ParagraphStyle('body',fontName='DV',fontSize=10,leading=14,spaceAfter=8,textColor=colors.HexColor('#263648'))
title=ParagraphStyle('title',fontName='DVB',fontSize=22,leading=27,spaceAfter=14,textColor=colors.HexColor('#12334d'))
head=ParagraphStyle('head',fontName='DVB',fontSize=13,leading=17,spaceBefore=9,spaceAfter=5,textColor=colors.HexColor('#176b75'),keepWithNext=True)
meta=ParagraphStyle('meta',fontName='DV',fontSize=9,leading=13,spaceAfter=7,textColor=colors.HexColor('#425e70'))
flow=[]
for i,ln in enumerate((root/'manuscript.md').read_text().splitlines()):
    if not ln.strip():continue
    sty=body
    if ln.startswith('# '): sty=title;ln=ln[2:]
    elif ln.startswith('## '): sty=head;ln=ln[3:]
    elif i<7:sty=meta
    ln=ln.replace('—','-').replace('–','-')
    flow.append(Paragraph(escape(ln),sty))
def footer(c,d):
    w,h=d.pagesize
    c.setStrokeColor(colors.HexColor('#a6c3c7'));c.line(48,43,w-48,43)
    c.setFillColor(colors.HexColor('#425e70')); c.setFont('DV',8)
    c.drawString(48,29,'UQSD-01.03  |  v0.1  |  Research note / not peer reviewed')
    c.drawRightString(w-48,29,str(d.page))
SimpleDocTemplate(str(root/'Research_Paper.pdf'),pagesize=(612,792),leftMargin=48,rightMargin=48,topMargin=46,bottomMargin=59,title='UQSD-01.03: Quantum Locality, Unitary Propagation and Operational Graph Distance',author='Ilakkuvaselvi Manoharan').build(flow,onFirstPage=footer,onLaterPages=footer)
