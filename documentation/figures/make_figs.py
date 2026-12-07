#!/usr/bin/env python3
"""Generate controller / datapath / overview schematics for the CEP report.

The visual language deliberately follows the Vahid "controller-on-the-left,
datapath-on-the-right" convention used in the course notes: rounded functional
blocks, thin Stealth arrows, control lines crossing the partition boundary.
"""
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, Circle, FancyArrowPatch, Rectangle
from matplotlib.lines import Line2D

# --- shared palette (kept slightly muted so it prints cleanly) -------------
C_CTRL  = "#fbf4d0"   # controller wash
C_DP    = "#dcebf7"   # datapath wash
C_MEM   = "#ffe6b0"   # memory / RF
C_REG   = "#cfe6cf"   # registers
C_MUX   = "#e6d8f5"   # muxes
C_CMP   = "#f7d4d4"   # comparators
C_EDGE  = "#3a3a3a"
INK     = "#1c1c1c"

def block(ax, x, y, w, h, text, fc, fs=10, ec=C_EDGE, lw=1.4, style="round,pad=0.02,rounding_size=0.08", bold=False):
    p = FancyBboxPatch((x, y), w, h, boxstyle=style, fc=fc, ec=ec, lw=lw, zorder=3)
    ax.add_patch(p)
    ax.text(x + w/2, y + h/2, text, ha="center", va="center", fontsize=fs,
            color=INK, zorder=4, fontweight="bold" if bold else "normal")
    return (x, y, w, h)

def arrow(ax, p0, p1, style="-|>", lw=1.3, color=C_EDGE, dashed=False, rad=0.0):
    a = FancyArrowPatch(p0, p1, arrowstyle=style, mutation_scale=12, lw=lw,
                        color=color, zorder=2,
                        connectionstyle=f"arc3,rad={rad}",
                        linestyle=(0, (5, 3)) if dashed else "solid")
    ax.add_patch(a)

def lbl(ax, x, y, t, fs=8.5, ha="center", va="center", color=INK, rot=0, bg=None):
    bb = dict(boxstyle="round,pad=0.12", fc=bg, ec="none") if bg else None
    ax.text(x, y, t, fontsize=fs, ha=ha, va=va, color=color, rotation=rot, zorder=6, bbox=bb)

# ===========================================================================
# FIGURE 1 — Controller / Datapath partition (the headline figure)
# ===========================================================================
def fig_partition(path):
    fig, ax = plt.subplots(figsize=(13.2, 8.0))
    ax.set_xlim(0, 132); ax.set_ylim(0, 80); ax.axis("off")

    # --- two big enclosing regions ---
    ax.add_patch(FancyBboxPatch((1.5, 2), 56, 76, boxstyle="round,pad=0.3,rounding_size=1.2",
                                fc=C_CTRL, ec="#b9a94e", lw=2, zorder=0))
    ax.add_patch(FancyBboxPatch((70, 2), 60.5, 76, boxstyle="round,pad=0.3,rounding_size=1.2",
                                fc=C_DP, ec="#6f9fce", lw=2, zorder=0))
    lbl(ax, 6.5, 75.5, "Controller  (control unit)", fs=13, ha="left"); 
    ax.text(6.5,75.5,"",)
    lbl(ax, 100, 75.5, "Datapath (DP)", fs=13)

    # ---------------- CONTROLLER (FSM bubbles) ----------------
    # interface listing top-left
    lbl(ax, 3.4, 71.5,
        "Inputs:  tick, cnt_eq_1, cnt_eq_0, green_time[3:0], KEY_ped, KEY_emerg, Reset",
        fs=7.4, ha="left")
    lbl(ax, 3.4, 69.4,
        "Outputs: R_e, R_a, cnt_sel[2:0], ns[2:0], ew[2:0], walk, pend, emerg, scode[2:0]",
        fs=7.4, ha="left")

    states = [
        ("S0\nNS-Grn", 12, 60, C_REG),
        ("S1\nNS-Yel", 30, 60, "#fff3c4"),
        ("S2\nRed-1",  47, 60, C_CMP),
        ("S3\nEW-Grn", 47, 44, C_REG),
        ("S4\nEW-Yel", 30, 44, "#fff3c4"),
        ("S5\nRed-2",  12, 44, C_CMP),
        ("S6\nWalk",   18, 26, "#cfe0f7"),
        ("S7\nClear",  40, 26, "#cfe0f7"),
    ]
    pos = {}
    for name, x, y, c in states:
        Circle((x, y), 5.2, fc=c, ec=C_EDGE, lw=1.4, zorder=3)
        ax.add_patch(Circle((x, y), 5.2, fc=c, ec=C_EDGE, lw=1.5, zorder=3))
        ax.text(x, y, name, ha="center", va="center", fontsize=8.2, zorder=4)
        pos[name.split("\n")[0]] = (x, y)

    # reset entry
    arrow(ax, (12, 70), (12, 65.2), lw=1.4)
    lbl(ax, 9.0, 67.6, "Reset", fs=7.5, ha="right")

    def edge(a, b, t, rad=0.0, dx=0, dy=0):
        (x0, y0), (x1, y1) = pos[a], pos[b]
        import math
        ang = math.atan2(y1 - y0, x1 - x0)
        sx, sy = x0 + 5.2*math.cos(ang), y0 + 5.2*math.sin(ang)
        ex, ey = x1 - 5.2*math.cos(ang), y1 - 5.2*math.sin(ang)
        arrow(ax, (sx, sy), (ex, ey), lw=1.2, rad=rad)
        lbl(ax, (sx+ex)/2 + dx, (sy+ey)/2 + dy, t, fs=6.8, bg="white")

    edge("S0","S1","cnt=1")
    edge("S1","S2","cnt=1")
    edge("S2","S3","ped'", dy=1.2)
    edge("S3","S4","cnt=1")
    edge("S4","S5","cnt=1")
    edge("S5","S0","cnt=1 . ped'", rad=-0.25, dx=-2.4)
    edge("S2","S6","ped", rad=0.28, dx=2.6)
    edge("S5","S6","ped", dx=-2.0)
    edge("S6","S7","cnt=1")
    edge("S7","S0","cnt=1", rad=-0.3, dx=2)

    lbl(ax, 29, 14.5,
        "binary-encoded, 8 states (3 bits) · ped_req latch · KEY_emerg masks light outputs only",
        fs=7.0, ha="center", color="#444")

    # ---------------- DATAPATH ----------------
    # clock divider
    cd  = block(ax, 73, 64, 17, 8.5, "Clk-Div\ncounter\n(÷50e6)", C_REG, fs=8)
    # switch loader mux + addr toggle
    mux = block(ax, 73, 50, 17, 9.5, "Sw-Load Amux\n2:1  (SW[3:0]/\nSW[7:4]) + addr FF", C_MUX, fs=7.4)
    # register file / SRAM
    rf  = block(ax, 99, 49, 26, 16, "RF / SRAM\n2 x 4-bit\n(synthesised in LUT/FF\n— below M9K threshold)",
                C_MEM, fs=7.8)
    lbl(ax, 96.6, 62.6, "W_a", fs=7, ha="right"); arrow(ax,(90,62.6),(99,62.6),lw=1.1)
    lbl(ax, 96.6, 59.0, "W_d", fs=7, ha="right"); arrow(ax,(90,53),(99,59),lw=1.1)
    lbl(ax, 96.6, 55.4, "W_e", fs=7, ha="right")
    lbl(ax, 96.6, 51.8, "R_a", fs=7, ha="right")
    # count datapath
    cmux = block(ax, 73, 33, 18, 11, "Cnt-Mux 5:1\ngreen_time / 3 /\n2 / 6 / (cnt-1)", C_MUX, fs=7.4)
    creg = block(ax, 99, 34, 17, 9, "count reg\n4-bit (en=tick)", C_REG, fs=8)
    dec  = block(ax, 99, 22, 17, 7.5, "decrementer\ncount - 1", C_DP, fs=7.6)
    cmp  = block(ax, 73, 20, 18, 9, "Cnt-Cmp\ncnt=1? cnt=0?", C_CMP, fs=7.8)
    # display path
    disp = block(ax, 99, 5.5, 26, 11, "BCD split (ones/tens)\n+ 3x seven-seg ROM\n-> HEX0/HEX1/HEX2",
                 C_DP, fs=7.6)

    # internal datapath wiring
    arrow(ax, (116, 38.5), (116, 30.5), lw=1.1); arrow(ax, (107, 22), (91, 30), lw=1.1, rad=0.15)  # cnt->dec->mux
    arrow(ax, (91, 39), (99, 38.5), lw=1.1)   # cnt-mux -> count reg
    arrow(ax, (107, 34), (91, 24.5), lw=1.1, rad=-0.1)  # count -> cmp
    arrow(ax, (107, 34), (112, 16.5), lw=1.1, rad=0.1)  # count -> display
    arrow(ax, (112, 49), (99, 43), lw=1.1, rad=0.1)     # green_time from RF -> cnt mux region
    lbl(ax, 110, 47.2, "R_d = green_time[3:0]", fs=6.6, ha="center", color="#225")

    # ===== control lines crossing the partition (controller -> DP) =====
    ctrl_signals = [
        ("R_e / R_a",  56.5),
        ("cnt_sel[2:0]",53.0),
    ]
    # bus from controller right edge into datapath left edge
    for t, yy in [("R_a  (read addr)", 62.6), ("cnt_sel[2:0]", 39), ("light/seg outs", 11)]:
        pass

    # draw a clean control bundle
    arrow(ax, (57.5, 62.6), (73, 62.6), lw=1.4, color="#8a6d1f"); lbl(ax, 64, 64.3, "R_a, R_e", fs=7, color="#8a6d1f")
    arrow(ax, (57.5, 39), (73, 39), lw=1.4, color="#8a6d1f");     lbl(ax, 64, 41.0, "cnt_sel", fs=7, color="#8a6d1f")

    # status back (DP -> controller)
    arrow(ax, (73, 24.5), (57.5, 24.5), lw=1.4, color="#1d5a1d", dashed=True)
    lbl(ax, 64, 26.4, "cnt_eq_1 / cnt_eq_0", fs=6.8, color="#1d5a1d")
    arrow(ax, (99, 49), (57.5, 49), lw=1.0, color="#1d5a1d", dashed=True, rad=0.04)
    lbl(ax, 64, 50.6, "green_time", fs=6.8, color="#1d5a1d")

    # external pins entering datapath (top)
    for px, t in [(81.5, "CLOCK_50"), (105, "SW[7:0]")]:
        arrow(ax, (px, 78.5), (px, 73 if px<90 else 65), lw=1.1, color="#444")
        lbl(ax, px, 79.6, t, fs=7, color="#333")
    # external outputs leaving datapath (bottom)
    for px, t in [(112, "HEX0/1/2")]:
        arrow(ax, (px, 5.5), (px, 1.5), lw=1.1, color="#444")
        lbl(ax, px, 0.6, t, fs=7, color="#333")

    # controller drives board light outputs directly
    arrow(ax, (47, 38.8), (47, 2.2), lw=1.0, color="#444", rad=0.0)
    lbl(ax, 49.5, 6.5, "LEDR[9:0]\n(ns/ew/walk/\npend/emerg)", fs=6.8, ha="left", color="#333")

    # legend
    lg = [("#cfe6cf","register / counter"), ("#e6d8f5","mux"),
          ("#ffe6b0","register file"), ("#f7d4d4","comparator")]
    for i,(c,t) in enumerate(lg):
        ax.add_patch(Rectangle((2+ i*0, 78.2 - 0), 0,0))
    fig.tight_layout()
    fig.savefig(path, dpi=210, bbox_inches="tight", facecolor="white")
    plt.close(fig)

# ===========================================================================
# FIGURE 2 — System / structural overview (3.1)
# ===========================================================================
def fig_overview(path):
    fig, ax = plt.subplots(figsize=(12.5, 6.6))
    ax.set_xlim(0, 125); ax.set_ylim(0, 66); ax.axis("off")

    # FPGA boundary
    ax.add_patch(FancyBboxPatch((30, 4), 64, 58, boxstyle="round,pad=0.3,rounding_size=1.2",
                                fc="#eef4fb", ec="#5f7fb0", lw=2, zorder=0))
    lbl(ax, 62, 59.5, "Cyclone IV E  EP4CE115F29C7  (top_level)", fs=11)

    # internal blocks
    clk  = block(ax, 35, 46, 22, 8, "clock divider\n50 MHz -> 1 Hz tick", C_REG, fs=8)
    swl  = block(ax, 35, 33, 22, 8, "switch loader\n(write port)", C_MUX, fs=8)
    sram = block(ax, 35, 20, 22, 8, "SRAM U1\n2 x 4-bit", C_MEM, fs=8)
    fsm  = block(ax, 66, 30, 24, 18, "TrafficController U2\n8-state HLSM\n(3 processes)", C_CTRL, fs=8.5, bold=True)
    seg  = block(ax, 66, 12, 24, 10, "sevenSeg U3/U4/U5\nBCD -> 7-seg", C_DP, fs=8)

    arrow(ax, (57, 50), (66, 45)); lbl(ax,62,49,"tick",fs=7,bg="white")
    arrow(ax, (57, 24), (66, 38), rad=0.12); lbl(ax,60,29,"green_time",fs=7,bg="white")
    arrow(ax, (66, 35), (57, 26), rad=0.12); lbl(ax,60,33.5,"R_a/R_e",fs=7,bg="white")
    arrow(ax, (78, 30), (78, 22)); lbl(ax,84,26,"count/state",fs=7,bg="white")
    arrow(ax, (46,33),(46,28)); lbl(ax,49,30.5,"SW data",fs=6.6,ha="left")

    # external world – inputs (left): terminate cleanly at the FPGA boundary
    for y,t in [(50,"CLOCK_50"),(41,"SW[7:0]"),(33,"KEY[0] ped"),(26,"KEY[1] emerg"),(18,"Reset (SW17)")]:
        block(ax, 2, y-2.4, 20, 5, t, "#f0e6f7", fs=7.6)
        arrow(ax, (22, y), (30, y), lw=1.0)

    # external world – outputs (right): leave cleanly from FPGA boundary
    for y,t in [(46,"LEDR[2:0] NS"),(40,"LEDR[5:3] EW"),(34,"LEDR[6] walk"),(28,"LEDR[7] pend"),(22,"LEDR[9] emerg"),(15,"HEX0/1/2")]:
        block(ax, 100, y-2.2, 22, 4.6, t, "#dff0df", fs=7.4)
        arrow(ax, (90, y), (100, y), lw=1.0, rad=0.04)

    fig.tight_layout()
    fig.savefig(path, dpi=210, bbox_inches="tight", facecolor="white")
    plt.close(fig)

# ===========================================================================
# FIGURE 3 — Controller ASM-ish state diagram (standalone, for 3.2)
# ===========================================================================
def fig_controller(path):
    fig, ax = plt.subplots(figsize=(11.5, 7.4))
    ax.set_xlim(0, 115); ax.set_ylim(0, 74); ax.axis("off")
    lbl(ax, 57, 71, "TrafficController — 8-state HLSM (binary encoding 000..111)", fs=12)

    states = [
        ("S0","NS Green\nload SW[3:0]", 18, 58, C_REG),
        ("S1","NS Yellow\n3 s", 50, 58, "#fff3c4"),
        ("S2","All-Red 1\n2 s", 82, 58, C_CMP),
        ("S3","EW Green\nload SW[7:4]", 82, 36, C_REG),
        ("S4","EW Yellow\n3 s", 50, 36, "#fff3c4"),
        ("S5","All-Red 2\n2 s", 18, 36, C_CMP),
        ("S6","Ped Walk\n6 s  (LEDR6)", 33, 14, "#cfe0f7"),
        ("S7","Ped Clear\n2 s", 67, 14, "#cfe0f7"),
    ]
    pos={}
    for code,desc,x,y,c in states:
        ax.add_patch(Circle((x,y),6.6, fc=c, ec=C_EDGE, lw=1.6, zorder=3))
        ax.text(x,y+1.4, code, ha="center", va="center", fontsize=10, fontweight="bold", zorder=4)
        ax.text(x,y-2.3, desc, ha="center", va="center", fontsize=6.8, zorder=4)
        pos[code]=(x,y)

    arrow(ax,(18,70),(18,64.8),lw=1.5); lbl(ax,13.5,67.5,"Reset",fs=8,ha="right")

    import math
    def edge(a,b,t,rad=0.0,dx=0,dy=0):
        (x0,y0),(x1,y1)=pos[a],pos[b]
        ang=math.atan2(y1-y0,x1-x0)
        s=(x0+6.6*math.cos(ang),y0+6.6*math.sin(ang))
        e=(x1-6.6*math.cos(ang),y1-6.6*math.sin(ang))
        arrow(ax,s,e,lw=1.3,rad=rad)
        mx,my=((s[0]+e[0])/2+dx,(s[1]+e[1])/2+dy)
        lbl(ax,mx,my,t,fs=7.6,bg="white")

    edge("S0","S1","cnt=1")
    edge("S1","S2","cnt=1")
    edge("S2","S3","ped_req'", dx=3.0)
    edge("S3","S4","cnt=1")
    edge("S4","S5","cnt=1")
    edge("S5","S0","cnt=1 ·\nped_req'", rad=-0.22, dx=-3.5)
    edge("S2","S6","ped_req", rad=0.3, dx=4.5)
    edge("S5","S6","ped_req", dx=-3.2,dy=-1)
    edge("S6","S7","cnt=1")
    edge("S7","S0","cnt=1", rad=-0.32, dx=2, dy=2)

    ax.text(57, 2.5,
        "Emergency: KEY_emerg='0' forces ns=ew=\"100\" (red) and emerg=1 in the output decoder only;\n"
        "the state register and countdown are untouched, so the cycle resumes on release.",
        ha="center", va="center", fontsize=7.6, color="#444",
        bbox=dict(boxstyle="round,pad=0.4", fc="#fff7e6", ec="#d9b96b"))
    fig.tight_layout()
    fig.savefig(path, dpi=210, bbox_inches="tight", facecolor="white")
    plt.close(fig)

if __name__ == "__main__":
    import os
    here = os.path.dirname(os.path.abspath(__file__))
    fig_partition(os.path.join(here, "fig_partition.png"))
    fig_overview(os.path.join(here, "fig_overview.png"))
    fig_controller(os.path.join(here, "fig_controller.png"))
    print("figures written")
