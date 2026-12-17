"""Gera favicon.png e apple-touch-icon.png com a mesma geometria do logo.svg.

Uso: python _templates/gera_icones.py .   (a partir da raiz do projeto)
"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, PathPatch
from matplotlib.path import Path

saida = sys.argv[1]

def desenha(tamanho_px, arquivo, raio=14):
    dpi = 100
    fig = plt.figure(figsize=(tamanho_px / dpi, tamanho_px / dpi), dpi=dpi)
    ax = fig.add_axes([0, 0, 1, 1])
    ax.set_xlim(0, 64); ax.set_ylim(64, 0); ax.axis("off")
    esc = tamanho_px / 64  # pontos de linha proporcionais ao tamanho
    lw = lambda u: u * esc * 72 / dpi
    ax.add_patch(FancyBboxPatch((0, 0), 64, 64, boxstyle="round,pad=0,rounding_size=" + str(raio),
                                fc="#1a5a85", ec="none"))
    ax.plot([10, 54], [22, 22], color="white", alpha=0.45, lw=lw(2.5),
            dashes=(1.4, 1.4), solid_capstyle="round", dash_capstyle="round")
    verts = [(10, 50), (16, 50),
             (22, 50), (23, 14), (31, 15),
             (37, 16), (38, 25), (44, 23.5),
             (48, 22.4), (50, 22), (54, 22)]
    codes = [Path.MOVETO, Path.LINETO] + [Path.CURVE4] * 9
    ax.add_patch(PathPatch(Path(verts, codes), fc="none", ec="white", lw=lw(5),
                           capstyle="round", joinstyle="round"))
    fig.savefig(arquivo, dpi=dpi, transparent=True)
    plt.close(fig)

desenha(64, f"{saida}/favicon.png")
desenha(180, f"{saida}/apple-touch-icon.png", raio=0)  # o iOS aplica a própria máscara
