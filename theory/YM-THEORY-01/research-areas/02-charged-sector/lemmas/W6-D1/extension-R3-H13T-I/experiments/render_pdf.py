from pathlib import Path
import subprocess, re, html
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.enums import TA_LEFT
from reportlab.lib.colors import HexColor
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.pagesizes import letter
root=Path(__file__).resolve().parents[1]
pdfmetrics.registerFont(TTFont("DejaVu","/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"))
pdfmetrics.registerFont(TTFont("DejaVuBold","/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"))
styles={
"title":ParagraphStyle("title",fontName="DejaVuBold",fontSize=18,leading=22,spaceAfter=12,textColor=HexColor("#172D44")),
"heading":ParagraphStyle("heading",fontName="DejaVuBold",fontSize=12,leading=15,spaceBefore=12,spaceAfter=6,textColor=HexColor("#172D44"),keepWithNext=True),
"body":ParagraphStyle("body",fontName="DejaVu",fontSize=9.4,leading=13.8,spaceAfter=8,splitLongWords=True),
}
for file in [root/"manuscript.md",root/"companion/center-fixed.md",root/"companion/occupation.md"]:
    src=file.read_text()
    title=re.search(r'^title: "(.*)"',src,re.M).group(1)
    r=subprocess.run(["pandoc",str(file),"-t","plain","--wrap=none"],check=True,capture_output=True,text=True)
    text=r.stdout.replace("$\\frac{K(x,R_g y)}{K(x,R_{g+s}y)}\\in[e^{-2\\beta E\\delta}, e^{2\\beta E\\delta}].$","K(x,R_g y) / K(x,R_(g+s)y) belongs to [exp(-2βEδ), exp(2βEδ)].")
    text=text.replace("$N_\\chi\\ge 2\\sum_{j=0}^{k-1}I_j$","N_χ ≥ 2 Σ_(j=0)^(k−1) I_j")
    text=text.replace("$\\frac{|K_{\\chi,m}^{\\rm stationary}(x,y)|}{K_{0,m}^{\\rm stationary}(x,y)} \\le (1-p_\\delta(1-\\rho^2))^{\\lfloor m/2\\rfloor}.$","|K_(χ,m)^stationary(x,y)| / K_(0,m)^stationary(x,y) ≤ (1 − p_δ(1 − ρ²))^floor(m/2).")
    def para(s,style):return Paragraph(html.escape(s).replace("\n"," "),styles[style])
    story=[para(title,"title"),para("Ilakkuvaselvi Manoharan • Independent research • 30 December 2026 • v0.1","body")]
    for block in re.split(r'\n\s*\n',text.strip()):
        style="heading" if re.match(r'^(Abstract|[1-9]\. [A-Z0-9])',block) and len(block)<120 else "body"
        story.append(para(block,style))
    out=root/"pdf"/(file.stem+".pdf")
    def footer(canvas,doc):
        canvas.setFont("DejaVu",8);canvas.setFillColor(HexColor("#555555"));canvas.drawString(50,30,"H13T-I • Finite-cutoff analytic checkpoint");canvas.drawRightString(562,30,str(doc.page))
    SimpleDocTemplate(str(out),pagesize=letter,leftMargin=50,rightMargin=50,topMargin=46,bottomMargin=48,title=title,author="Ilakkuvaselvi Manoharan (AI-assisted research)").build(story,onFirstPage=footer,onLaterPages=footer)
