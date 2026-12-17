"""Gera o ícone do site: um controle de videogame em pixel art sobre um underscore.

O "_" embaixo do controle é o "under" de Under Control e também o cursor de
terminal. No logo da barra de navegação o cursor pisca (animação em CSS dentro
do SVG, desligada para quem pede menos movimento); nos PNG ele fica fixo.
Uma única geometria produz logo.svg, logo-escuro.svg, favicon.png e
apple-touch-icon.png. Uso, a partir da raiz do projeto:

    python _templates/gera_icones.py .
"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, Rectangle

saida = sys.argv[1]
DY = -6  # sobe o controle para abrir espaço ao cursor

# Retângulos (x, y, largura, altura) no quadro 64 x 64, em pixels de 4 unidades.
CORPO = [(12, 22, 40, 4), (8, 26, 48, 12), (8, 38, 16, 4), (40, 38, 16, 4),
         (8, 42, 8, 4), (48, 42, 8, 4)]
FUROS = [(16, 26, 4, 12), (12, 30, 12, 4),   # direcional
         (40, 26, 4, 4), (48, 30, 4, 4)]     # botões
CURSOR = (8, 47, 48, 5)


def ret(r, cor, dy=0, extra=""):
    x, y, w, h = r
    return f'<rect x="{x}" y="{y + dy}" width="{w}" height="{h}" fill="{cor}"{extra}/>'


def svg(fundo, marca):
    corpo = "".join(ret(r, marca, DY) for r in CORPO)
    furos = "".join(ret(r, fundo, DY) for r in FUROS)
    cursor = ret(CURSOR, marca, 0, ' class="cursor"')
    return (
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64" role="img" '
        'aria-label="Under Control" shape-rendering="crispEdges">\n'
        '  <!-- Controle em pixel art sobre um underscore: gerado por _templates/gera_icones.py -->\n'
        '  <style>.cursor{animation:pisca 1.1s steps(1) infinite}'
        '@keyframes pisca{50%{opacity:0}}'
        '@media (prefers-reduced-motion:reduce){.cursor{animation:none}}</style>\n'
        f'  <rect width="64" height="64" rx="14" fill="{fundo}"/>\n'
        f'  {corpo}\n  {furos}\n'
        f'  {cursor}\n</svg>\n'
    )


def png(tamanho, arquivo, raio=14):
    dpi = 100
    fig = plt.figure(figsize=(tamanho / dpi, tamanho / dpi), dpi=dpi)
    ax = fig.add_axes([0, 0, 1, 1])
    ax.set_xlim(0, 64); ax.set_ylim(64, 0); ax.axis("off")
    ax.add_patch(FancyBboxPatch((0, 0), 64, 64, fc="black", ec="none",
                                boxstyle=f"round,pad=0,rounding_size={raio}"))
    for cor, lista, dy in (("white", CORPO, DY), ("black", FUROS, DY), ("white", [CURSOR], 0)):
        for x, y, w, h in lista:
            ax.add_patch(Rectangle((x, y + dy), w, h, fc=cor, ec="none", antialiased=False))
    fig.savefig(arquivo, dpi=dpi, transparent=True)
    plt.close(fig)


open(f"{saida}/logo.svg", "w").write(svg("#000000", "#ffffff"))
open(f"{saida}/logo-escuro.svg", "w").write(svg("#ffffff", "#000000"))
png(64, f"{saida}/favicon.png")
png(180, f"{saida}/apple-touch-icon.png", raio=0)  # o iOS aplica a própria máscara
