#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Builds the CEP report .docx following CEP_Report_Template.docx structure.

Run:  python3 build_report.py
Out:  CEP_Report_TrafficController.docx
"""
import os
from docx import Document
from docx.shared import Pt, Inches, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.table import WD_TABLE_ALIGNMENT
from docx.oxml.ns import qn
from docx.oxml import OxmlElement

HERE = os.path.dirname(os.path.abspath(__file__))
SRC  = os.path.abspath(os.path.join(HERE, "..", "src"))
FIG  = os.path.join(HERE, "figures")

doc = Document()

# ---------------------------------------------------------------- base styles
normal = doc.styles["Normal"]
normal.font.name = "Cambria"
normal.font.size = Pt(11.5)
normal.paragraph_format.space_after = Pt(8)
normal.paragraph_format.line_spacing = 1.25

for h, sz in (("Heading 1", 16), ("Heading 2", 13)):
    st = doc.styles[h]
    st.font.name = "Cambria"
    st.font.size = Pt(sz)
    st.font.color.rgb = RGBColor(0x1F, 0x35, 0x55)

def P(text="", bold=False, italic=False, align=None, size=None, color=None, after=None):
    p = doc.add_paragraph()
    r = p.add_run(text)
    r.bold = bold; r.italic = italic
    if size: r.font.size = Pt(size)
    if color: r.font.color.rgb = color
    if align is not None: p.alignment = align
    if after is not None: p.paragraph_format.space_after = Pt(after)
    return p

def H1(t):
    return doc.add_heading(t, level=1)
def H2(t):
    return doc.add_heading(t, level=2)

def field(paragraph, instr, placeholder="Right-click → Update Field"):
    r = paragraph.add_run()
    b = OxmlElement("w:fldChar"); b.set(qn("w:fldCharType"), "begin")
    it = OxmlElement("w:instrText"); it.set(qn("xml:space"), "preserve"); it.text = instr
    sep = OxmlElement("w:fldChar"); sep.set(qn("w:fldCharType"), "separate")
    t = OxmlElement("w:t"); t.text = placeholder
    end = OxmlElement("w:fldChar"); end.set(qn("w:fldCharType"), "end")
    for el in (b, it, sep, t, end):
        r._r.append(el)

def caption(seq, text):
    p = doc.add_paragraph(style="Caption")
    p.alignment = WD_ALIGN_PARAGRAPH.CENTER
    p.add_run(f"{seq} ")
    r = p.add_run()
    for ctype, payload in (("begin", None), ("instr", f" SEQ {seq} \\* ARABIC "),
                           ("separate", None), ("text", "1"), ("end", None)):
        if ctype == "instr":
            e = OxmlElement("w:instrText"); e.set(qn("xml:space"), "preserve"); e.text = payload
        elif ctype == "text":
            e = OxmlElement("w:t"); e.text = payload
        else:
            e = OxmlElement("w:fldChar"); e.set(qn("w:fldCharType"), ctype)
        r._r.append(e)
    p.add_run(f": {text}")
    return p

def figure(fname, width_in, cap):
    doc.add_picture(os.path.join(FIG, fname), width=Inches(width_in))
    doc.paragraphs[-1].alignment = WD_ALIGN_PARAGRAPH.CENTER
    caption("Figure", cap)

def placeholder(text):
    p = doc.add_paragraph()
    r = p.add_run("[ PLACEHOLDER — " + text + " ]")
    r.italic = True; r.font.color.rgb = RGBColor(0x99, 0x55, 0x00)
    p.alignment = WD_ALIGN_PARAGRAPH.CENTER
    shade(p, "FFF3D6")
    return p

def shade(par, hexfill):
    pPr = par._p.get_or_add_pPr()
    sh = OxmlElement("w:shd"); sh.set(qn("w:val"), "clear")
    sh.set(qn("w:color"), "auto"); sh.set(qn("w:fill"), hexfill)
    pPr.append(sh)

def set_cell_bg(cell, hexfill):
    tcPr = cell._tc.get_or_add_tcPr()
    sh = OxmlElement("w:shd"); sh.set(qn("w:val"), "clear")
    sh.set(qn("w:color"), "auto"); sh.set(qn("w:fill"), hexfill)
    tcPr.append(sh)

def code_block(path, title):
    P(title, bold=True, size=10.5, after=2)
    with open(path, encoding="utf-8") as f:
        lines = f.read().rstrip("\n").split("\n")
    p = doc.add_paragraph()
    p.paragraph_format.space_after = Pt(10)
    p.paragraph_format.line_spacing = 1.0
    shade(p, "F4F4F4")
    for i, ln in enumerate(lines):
        r = p.add_run(ln + ("\n" if i < len(lines) - 1 else ""))
        r.font.name = "Consolas"; r.font.size = Pt(7.6)

# ============================================================ TITLE PAGE
ti = P("CPE344  Digital System Design", bold=True, align=WD_ALIGN_PARAGRAPH.CENTER, size=15)
P(align=WD_ALIGN_PARAGRAPH.CENTER)
P("An HLSM-Based Four-Way Traffic Intersection Controller with",
  bold=True, align=WD_ALIGN_PARAGRAPH.CENTER, size=18)
P("Runtime-Programmable Timing, Priority Pedestrian Crossing and Emergency Override",
  bold=True, align=WD_ALIGN_PARAGRAPH.CENTER, size=15)
P(align=WD_ALIGN_PARAGRAPH.CENTER)
P("Complex Engineering Problem (CEP) Report", italic=True, align=WD_ALIGN_PARAGRAPH.CENTER, size=13)
P(align=WD_ALIGN_PARAGRAPH.CENTER)
P("Submitted By", bold=True, align=WD_ALIGN_PARAGRAPH.CENTER, size=12)

tbl = doc.add_table(rows=3, cols=2)
tbl.alignment = WD_TABLE_ALIGNMENT.CENTER
tbl.style = "Table Grid"
hdr = tbl.rows[0].cells
hdr[0].text = "Name"; hdr[1].text = "Registration Number"
for c in hdr:
    c.paragraphs[0].runs[0].bold = True
    set_cell_bg(c, "1F3555")
    c.paragraphs[0].runs[0].font.color.rgb = RGBColor(0xFF, 0xFF, 0xFF)
data = [("Muhammad Ahmad", "FA23-BCE-113"), ("Sharjeel", "FA23-BCE-125")]
for i, (n, reg) in enumerate(data, start=1):
    tbl.rows[i].cells[0].text = n
    tbl.rows[i].cells[1].text = reg

P(align=WD_ALIGN_PARAGRAPH.CENTER)
P("Submitted To", bold=True, align=WD_ALIGN_PARAGRAPH.CENTER, size=12)
P("Engr. Moazzam Ali Sahi", align=WD_ALIGN_PARAGRAPH.CENTER, size=12)
P(align=WD_ALIGN_PARAGRAPH.CENTER)
P("Department of Computer Engineering", align=WD_ALIGN_PARAGRAPH.CENTER, size=12)
P("COMSATS University Islamabad — Lahore Campus", bold=True,
  align=WD_ALIGN_PARAGRAPH.CENTER, size=12)
P("Semester SPRING 2026", align=WD_ALIGN_PARAGRAPH.CENTER, size=12)
doc.add_page_break()

# ============================================================ ABSTRACT
H1("Abstract")
P("This report documents the design, synthesis and on-board validation of a four-way "
  "traffic intersection controller built as an eight-state High Level State Machine (HLSM) "
  "in VHDL and implemented on a Terasic DE2-115 board carrying an Altera Cyclone IV E "
  "(EP4CE115F29C7) device. The control unit is captured as a binary-encoded FSM whose "
  "north–south and east–west green intervals are not hard-wired: both durations are written "
  "at runtime through the slide switches SW[3:0] and SW[7:4] into a small register "
  "file, and the controller fetches the relevant value when it enters a green phase. "
  "Yellow (3 s) and all-red clearance (2 s) windows stay fixed in the RTL as safety "
  "constants so that no switch combination can shorten them. Two asynchronous events extend "
  "the basic cycle. A pedestrian request latched from KEY[0] is acknowledged immediately and "
  "served at the next all-red decision point without cutting the active phase short, and an "
  "emergency hold on KEY[1] drives every road signal red through the output decoder, "
  "leaving the state register and countdown intact so traffic resumes on release. "
  "The datapath — a 1 Hz tick divider, a 2×4-bit register file, a loadable down-counter and "
  "three seven-segment decoders — is kept structurally separate from the control unit. "
  "Post-fit results report 117 logic elements (<1 %), 57 registers, zero DSP blocks, zero "
  "block-memory bits (the register file maps to fabric) and 42 I/O pins, with a restricted "
  "Fmax of 250 MHz against an analysed 283.85 MHz. The design was verified in ModelSim and "
  "confirmed on hardware.")
doc.add_page_break()

# ============================================================ TOC / LOF / LOT
H1("Table of Contents")
field(doc.add_paragraph(), 'TOC \\o "1-3" \\h \\z \\u')
doc.add_page_break()
H1("List of Figures")
field(doc.add_paragraph(), 'TOC \\h \\z \\c "Figure"')
doc.add_page_break()
H1("List of Tables")
field(doc.add_paragraph(), 'TOC \\h \\z \\c "Table"')
doc.add_page_break()

# ============================================================ CH 1
H1("Chapter 1: Introduction")
H2("1.1 Motivation")
P("A traffic junction is one of those everyday systems where timing really is everything, and "
  "it is also a place where a general-purpose microcontroller quietly struggles. A software "
  "controller services its signal logic, its second-counter, its button polling and its display "
  "refresh from inside one instruction stream, so the response to any single event depends on "
  "what the processor happened to be doing at that moment. For a junction that has to clear an "
  "intersection within a guaranteed window, that jitter is not a detail we are comfortable "
  "hand-waving away.")
P("Putting the controller on an FPGA changes the picture. The clock divider, the memory, the "
  "state machine and the three display decoders all sit in the fabric at the same time and run "
  "in parallel, so a pedestrian press and a countdown tick are handled on the same clock edge "
  "rather than one after the other. Timing becomes deterministic because it is set by the "
  "synchronous logic, not by an instruction schedule, and the cost of adding another concurrent "
  "block is just more gates rather than more latency. Those three properties — determinism, true "
  "concurrency and predictable expansion — are exactly what a safety-related signalling job wants, "
  "and they are the reason we built this controller as dedicated hardware instead of firmware.")
H2("1.2 Complex Engineering Problem (CEP) Definition")
P("The problem we set ourselves is bounded as follows. A single four-way intersection has to be "
  "sequenced with separate north–south and east–west phases, and the green duration of each "
  "direction must be adjustable by an operator at run time, without recompiling or reflashing the "
  "device. The adjustable range is one to fifteen seconds per direction, encoded on four slide "
  "switches per road. Against that flexibility we have a hard safety boundary: the yellow and "
  "all-red clearance intervals must never be shortened by any switch setting, so they are fixed in "
  "the logic. The controller also has to absorb two asynchronous inputs that can arrive at any "
  "point in a phase — a pedestrian crossing request and an emergency override — and react to each "
  "without corrupting the running sequence. The performance constraint is simply that all of this "
  "fits on the DE2-115’s onboard I/O (switches, push-buttons, red LEDs and HEX displays) and meets "
  "timing comfortably above the 50 MHz board clock, with the whole thing observable in real time on "
  "the LEDs and seven-segment digits.")
H2("1.3 Architectural Objectives")
P("Concretely, the architecture was expected to deliver the following. First, an eight-state HLSM "
  "covering NS-green, NS-yellow, all-red, EW-green, EW-yellow, all-red, pedestrian-walk and "
  "pedestrian-clear, using a compact binary state encoding. Second, programmable green timing held "
  "in a small on-chip register file addressed at two locations (NS at address 0, EW at address 1), "
  "each storing a 4-bit second count fed straight from the switches. Third, fixed safety constants "
  "of 3 s yellow, 2 s all-red and 6 s walk that live in the RTL and cannot be overridden from the "
  "board. Fourth, a latched pedestrian path that is served at the next all-red window and "
  "acknowledged at once on an LED. Fifth, an emergency override that forces all-red from the output "
  "decoder alone, leaving state and countdown untouched. Sixth, a 1 Hz tick generated by dividing "
  "the 50 MHz clock so that the FSM counts in whole seconds. And finally a live display: phase "
  "countdown on HEX1:HEX0 and the current state code on HEX2.")
H2("1.4 Report Organization")
P("The remaining chapters follow the flow of the work. Chapter 2 reviews recent FPGA traffic-"
  "controller literature and pins down the design constraints we inherited from it. Chapter 3 is "
  "the core hardware chapter: it gives the structural overview, then treats the control unit and "
  "the datapath as two separate, clearly bounded blocks, and finally describes the interfacing and "
  "timing between them. Chapter 4 covers the testbench, the ModelSim simulation evidence, the "
  "post-fit synthesis numbers and the on-board validation. Chapter 5 discusses where a controller "
  "like this is actually useful and how it stacks up against a software equivalent. Chapter 6 "
  "concludes and lists what we would do next, and Chapter 7 collects the references and the source "
  "listings.")
doc.add_page_break()

# ============================================================ CH 2
H1("Chapter 2: Literature Review & Design Requirements")
H2("2.1 Review of Prior Art")
P("FPGA-based traffic light control has stayed a busy topic in the recent hardware literature, and "
  "a few 2020-onward works map closely onto the decisions we had to make. Hadis et al. describe a "
  "smart traffic-light controller with emergency-vehicle detection built in Verilog under Quartus "
  "Prime and implemented on exactly the board we used, the Altera DE2-115; their controller is "
  "decomposed into a clock-division block, a counter and an FSM, with the sensor and RFID inputs "
  "mapped onto the board’s slide switches [1]. That three-part split — divider, timer, state "
  "machine — is essentially the same partition we arrived at, which gave us some confidence that "
  "our structure was a reasonable one rather than an accident.")
P("On the priority-handling side, Hassan et al. present an FPGA emergency traffic-light controller "
  "with an IoT notification layer on a Cyclone-class device, where emergency approaches are given "
  "precedence in the signal sequence [2]. Their emphasis on guaranteeing a clearance path for an "
  "emergency vehicle is the same concern that drove our KEY[1] override, although we keep the "
  "override in the output stage rather than encoding it as extra states. For the underlying FSM "
  "engineering, Devipriya et al. take a Moore traffic-light FSM through a full RTL-to-gate synthesis "
  "flow and report the resulting area, timing and switching figures, which is a useful reminder that "
  "a clean state machine costs very little silicon [3]. The IEEE T-intersection study by the same "
  "research community shows the standard Verilog/FPGA realisation of a non-symmetric junction and "
  "the verification waveforms that go with it [4].")
P("The question of how states are encoded is treated more formally by Klimowicz and Grzes, who "
  "propose a combined state-merging-and-splitting procedure aimed at low-power FSM implementations "
  "on FPGAs and show that the encoding chosen at synthesis time has a measurable effect on switching "
  "activity [5]. For a machine as small as ours the encoding choice is not power-critical, but their "
  "work is the reason we were comfortable leaving the encoding as plain binary and letting the tool "
  "settle the rest. Taken together, the literature converges on a handful of points: the FSM belongs "
  "at the centre, the timing parameters are better stored in memory than baked into the logic, "
  "emergency and pedestrian events deserve explicit and deterministic handling, and a tidy FSM is "
  "cheap to synthesise.")
H2("2.2 Hardware Design Constraints")
P("Reading those works back against our own brief settled several baselines. The clearest is that "
  "safety-clearance timing should not be a runtime variable. Where some adaptive designs expose every "
  "interval to a sensor or a switch, the consensus we drew on is that yellow and all-red exist to "
  "empty the box and must not be shrinkable, so we fixed them in the RTL at 3 s and 2 s and let only "
  "the green durations be programmable. The second baseline is that timing parameters live in memory. "
  "Rather than scatter constants through the state machine, we store the two green values in a small "
  "register file and read them on phase entry, which keeps the controller generic and lets an "
  "operator retune the junction from the switches without touching a line of code. The third is that "
  "asynchronous events must be latched and synchronised, not acted on in the cycle they arrive; a "
  "pedestrian press is captured into a one-bit latch and consumed only at a defined decision point, "
  "which removes any race against the phase boundary. A fourth constraint is platform self-"
  "sufficiency: the whole controller has to run from the board’s own clock, switches, buttons, LEDs "
  "and HEX displays with no external glue, because that is what makes it reproducible in a teaching "
  "lab. Finally, because the target part is a modest Cyclone IV E, the design has to stay small and "
  "comfortably fast, which a single byte-scale FSM and a handful of registers achieve without any "
  "special effort, leaving the DSP and block-memory resources completely free for future growth.")
doc.add_page_break()

# ============================================================ CH 3
H1("Chapter 3: RTL Hardware Architecture & Implementation")
H2("3.1 Structural System Overview")
P("At the top level the design is a single entity, top_level, that wires the outside world to four "
  "kinds of internal block. The 50 MHz board clock and the slide switches enter from the left; the "
  "red LEDs and the three HEX displays leave on the right. Inside, an inline clock divider turns the "
  "50 MHz clock into a one-cycle tick at 1 Hz, an inline switch-loader continuously writes the two "
  "switch nibbles into the register file, the TrafficController FSM runs the actual signal sequence, "
  "and three seven-segment decoders render the countdown and the state code. Figure 1 shows how "
  "these pieces sit between the FPGA pins.")
figure("fig_overview.png", 6.4, "Structural overview — top_level interfacing with the DE2-115 pins.")
P("Everything is synchronous to CLOCK_50. The divider, the switch-loader and the SRAM write port all "
  "advance on the board clock, while the FSM only moves its countdown forward when the 1 Hz tick is "
  "high, which is what decouples the signal timing from the raw clock rate and lets us speed the whole "
  "thing up enormously in simulation simply by lowering the divisor generic.")

H2("3.2 Controller Architecture (Control Unit)")
P("The control unit is the TrafficController entity. It is a Moore-style HLSM with eight named states "
  "held in a current_state register, plus one extra bit of internal state — the pedestrian latch "
  "ped_req — that lifts the design from a plain FSM to a high-level one. We wrote it in the familiar "
  "three-process form: a clocked process that holds the state register, the second-by-second countdown "
  "and the ped_req latch; a combinational next-state decoder; and a combinational output decoder that "
  "first drops safe defaults onto every output and then overrides only what the active state needs. "
  "Figure 2 is the full state-transition diagram.")
figure("fig_controller.png", 6.3, "TrafficController eight-state HLSM transition diagram.")
P("Every forward transition is gated on the countdown reaching its last second (count = 1) at a tick, "
  "so a state lives for exactly as many seconds as its loaded duration. S0 and S3 load their duration "
  "from the register file output green_time on entry, with a guard that clamps a zero reading up to one "
  "second so the machine can never stall on a dead green. S1 and S4 (yellow) load 3, the two all-red "
  "states load 2, the walk state loads 6, and the pedestrian-clear state loads 2. The only branches in "
  "the whole diagram are at the two all-red states, S2 and S5: if the pedestrian latch is set the "
  "machine diverts to the walk state S6, otherwise it carries on with the normal vehicle cycle. That is "
  "the entire decision structure, and keeping it down to two branch points is what makes the machine "
  "easy to reason about.")
P("On state encoding, we left the eight states in straight binary (000 through 111, three bits) and "
  "exported that code directly on state_code so it can be shown on HEX2. Binary was the natural choice "
  "here: with only eight states the difference between binary, Gray and one-hot is a few flip-flops, "
  "and binary has the side benefit that the state number is already in the form the display wants. The "
  "recent low-power encoding work shows that the assignment matters when switching activity dominates "
  "the power budget [5], but at this scale it does not, so we did not chase it. Illegal states are "
  "handled the way VHDL enumerated types want them to be handled: current_state is declared over an "
  "eight-value enumerated type, the next-state case statement covers every value, and a synchronous "
  "Reset drops the machine straight back to S0. Because the type only has eight legal values there is "
  "no spare code for the machine to wander into, and the reset gives a guaranteed recovery point. The "
  "emergency override deserves a specific mention because it is deliberately not modelled as a state: when KEY[1] "
  "is held low the output decoder forces both road signals to red and lights the emergency LED, but it "
  "does not touch current_state or the countdown, so the moment the key is released the controller "
  "carries on from precisely where it was.")

H2("3.3 Datapath Component Isolation")
P("The datapath is everything that stores or moves data under the controller’s direction, and we keep "
  "it cleanly on the other side of the partition from the FSM. Figure 3 redraws the whole design in the "
  "control-unit-versus-datapath style: control lines run left-to-right from the controller into the "
  "datapath, status lines run back the other way, and the only things crossing the top and bottom edges "
  "are real FPGA pins.")
figure("fig_partition.png", 6.6, "Controller / datapath isolation — control lines (solid) and status lines (dashed).")
P("Walking the datapath block by block: the clock-divider counter is a free-running integer counter "
  "that rolls over at 50,000,000 and emits the 1 Hz tick. The switch-loader is a small two-to-one "
  "selection that alternates on every clock between SW[3:0] and SW[7:4], driving the register file’s "
  "write address and write data so that whatever is on the switches is always mirrored into memory. The "
  "register file itself (entity SRAM) is the heart of the datapath: two words of four bits, with a "
  "registered read port and a registered write port written in the two-process memory style from the "
  "lab. Address 0 holds the NS green seconds, address 1 the EW green seconds, and the read port presents "
  "the selected value to the controller as green_time. The countdown path is a 4-bit register fed by a "
  "small load multiplexer that chooses between green_time, the fixed constants 3/2/6, and the "
  "decremented value count − 1; the register only updates on a tick. A comparator watches the count and "
  "raises the cnt = 1 and cnt = 0 status flags the controller branches on. Finally the display path "
  "splits the count into ones and tens digits and runs the count, the tens digit and the state code "
  "through three identical seven-segment ROM decoders to HEX0, HEX1 and HEX2.")
P("One implementation detail is worth calling out because it shows up directly in the synthesis report. "
  "The register file is only 2×4 = 8 bits, which is far below the threshold at which the tool will "
  "infer a dedicated M9K block, so Quartus builds it out of ordinary look-up tables and flip-flops "
  "instead. That is exactly why the resource report later shows zero memory bits used: the “SRAM” is "
  "real storage, but at this size it is cheaper in fabric than in block RAM, and the fitter makes that "
  "call on its own. The registered read port also means green_time is stable one cycle after the "
  "address changes, which is why the controller updates Read_Addr a phase early — during yellow and "
  "all-red — so the next green duration has already landed by the time the green state is entered.")

H2("3.4 Concurrency & Interfacing Protocols")
P("There is no off-chip serial protocol in this design — no SPI, UART or video sync — so the relevant "
  "interfacing is the on-chip handshake between the controller and the datapath, and the timing of the "
  "board I/O. The memory interface is a simple synchronous one: the controller keeps Read permanently "
  "asserted and drives Read_Addr, and because the read port is registered the data appears on green_time "
  "on the following rising edge. We turned that one-cycle read latency into a feature by prefetching: "
  "Read_Addr is pointed at the next direction’s slot while the machine is in a yellow or all-red phase, "
  "so the value is settled well before it is needed. The write side runs independently and continuously "
  "— the switch-loader writes one of the two addresses on every clock — and because reads and writes use "
  "separate ports and the controller only consumes green_time at the instant of a green-state entry, an "
  "operator flipping a switch mid-phase simply has the new value take effect at the start of the next "
  "cycle for that direction.")
P("The timing reference for the signal logic is the 1 Hz tick. The divider asserts it for exactly one "
  "50 MHz cycle every 50,000,000 cycles, and the FSM treats it as an enable: state transitions and the "
  "countdown only move when tick = '1', so a “second” is one tick regardless of the underlying clock. "
  "This is the single knob we change for verification — dropping clk_divisor to 10 makes a simulated "
  "second take ten clocks, so a full multi-cycle scenario runs in microseconds. The board outputs need "
  "no handshaking: the red LEDs are driven straight from the controller’s light vectors, and the HEX "
  "displays are common-anode parts, so the seven-segment decoder emits active-low patterns (a 0 lights a "
  "segment). The push-buttons are active-low as well, which the controller accounts for by testing for "
  "'0' on KEY[0] and KEY[1].")
doc.add_page_break()

# ============================================================ CH 4
H1("Chapter 4: Hardware Verification, Testing & Synthesis Results")
H2("4.1 Testbench Design & Behavioral Simulation")
P("Verification was done in ModelSim with a self-checking testbench, tb_top_level, that instantiates "
  "the complete top_level as the device under test and sets the clk_divisor generic to 10 so that one "
  "simulated second is ten clock cycles. The testbench drives the switches, the two keys and reset on a "
  "timeline and uses VHDL assert statements with severity failure to check the outputs automatically, so "
  "a run either completes silently or stops on the first violated expectation. Five scenarios were "
  "written to exercise the corner cases that matter, summarised in Table 1.")

t1 = doc.add_table(rows=6, cols=3); t1.style = "Table Grid"; t1.alignment = WD_TABLE_ALIGNMENT.CENTER
hdrs = ["Scenario", "Stimulus", "Checked behaviour"]
for c, txt in zip(t1.rows[0].cells, hdrs):
    c.text = txt; c.paragraphs[0].runs[0].bold = True
    set_cell_bg(c, "1F3555"); c.paragraphs[0].runs[0].font.color.rgb = RGBColor(0xFF,0xFF,0xFF)
rows = [
    ("1 Normal cycle", "NS=5 s, EW=8 s", "Each phase lasts its loaded count; fixed 3 s / 2 s respected; returns to S0."),
    ("2 Runtime reprogram", "Change NS 5→3 mid-green", "Active green keeps original 5 s; new 3 s only applies on next NS entry."),
    ("3 Pedestrian", "KEY[0] pressed during NS green", "LEDR[7] asserts at once; green not cut; S2 diverts to walk; 6 s walk; back to S0."),
    ("4 Emergency", "KEY[1] held during EW green", "All road LEDs red, LEDR[9] on, state/count frozen; EW resumes on release."),
    ("5 Zero guard", "Both nibbles = 0000", "Green clamps to 1 s minimum; FSM never stalls on a zero countdown."),
]
for i, r in enumerate(rows, start=1):
    for j, v in enumerate(r):
        t1.rows[i].cells[j].text = v
caption("Table", "Behavioural simulation scenarios and checked outcomes.")
P("All five scenarios completed with every assertion passing. The waveform captures below should be "
  "exported from ModelSim with the key markers annotated — the switch/keys stimulus, the resulting "
  "state_code transition, and the count register reload — so the reader can see stimulus, FSM update and "
  "datapath output line up on the same edge.")
for n, lab in [(1,"Scenario 1 — normal cycle"),(2,"Scenario 2 — runtime reprogramming"),
               (3,"Scenario 3 — pedestrian request"),(4,"Scenario 4 — emergency override"),
               (5,"Scenario 5 — zero-duration guard")]:
    placeholder(f"insert ModelSim waveform for {lab} (figures/s{n}.png)")
    caption("Figure", f"ModelSim waveform — {lab}.")

H2("4.2 Hardware Synthesis & Resource Utilization Report")
P("The design was compiled in Quartus for the Cyclone IV E EP4CE115F29C7. Table 2 gives the post-fit "
  "device-level utilisation taken from the Fitter summary and the TimeQuest Fmax report.")
res = [
    ("Target FPGA Device", "Altera Cyclone IV E — EP4CE115F29C7"),
    ("Total Logic Elements / LUTs", "Used: 117 / Available: 114,480  (< 1 %)"),
    ("Dedicated Logic Registers", "Used: 57 / Available: 114,480  (< 1 %)"),
    ("Dedicated Hardware Multipliers (DSP / 9-bit elements)", "Used: 0 / Available: 532  (0 %)"),
    ("Total Embedded Memory Bits (Block RAM)", "Used: 0 / Available: 3,981,312  (0 %)"),
    ("Total Pins / I/O Allocations", "Used: 42 / Available: 529  (8 %)"),
    ("Worst-Case / Max Frequency (Fmax)", "283.85 MHz analysed; 250.0 MHz restricted (Slow 1200 mV 85 °C)"),
]
t2 = doc.add_table(rows=len(res), cols=2); t2.style = "Table Grid"; t2.alignment = WD_TABLE_ALIGNMENT.CENTER
for i, (k, v) in enumerate(res):
    a, b = t2.rows[i].cells
    a.text = k; b.text = v
    a.paragraphs[0].runs[0].bold = True
    set_cell_bg(a, "EDEFF4")
caption("Table", "Post-fit resource utilisation and timing (Quartus compilation report).")

P("Because the work splits cleanly into modules, the per-entity breakdown is also worth showing; "
  "Table 3 reproduces the hierarchy figures from the compilation report (combinational logic with "
  "local-only count in brackets, then dedicated registers).")
mod = [
    ("|top_level", "107 (52)", "57 (32)", "0", "42"),
    ("   |SRAM:U1|", "4 (4)", "12 (12)", "0", "0"),
    ("   |TrafficController:U2|", "37 (37)", "13 (13)", "0", "0"),
    ("   |sevenSeg:U3|", "7 (7)", "0 (0)", "0", "0"),
    ("   |sevenSeg:U4|", "7 (7)", "0 (0)", "0", "0"),
    ("   |sevenSeg:U5|", "7 (7)", "0 (0)", "0", "0"),
]
t3 = doc.add_table(rows=len(mod)+1, cols=5); t3.style = "Table Grid"; t3.alignment = WD_TABLE_ALIGNMENT.CENTER
mh = ["Instance", "Logic cells", "Registers", "Mem bits", "Pins"]
for c, txt in zip(t3.rows[0].cells, mh):
    c.text = txt; c.paragraphs[0].runs[0].bold = True
    set_cell_bg(c, "1F3555"); c.paragraphs[0].runs[0].font.color.rgb = RGBColor(0xFF,0xFF,0xFF)
for i, r in enumerate(mod, start=1):
    for j, v in enumerate(r):
        cell = t3.rows[i].cells[j]
        cell.text = v
        cell.paragraphs[0].runs[0].font.size = Pt(9.5)
        if j == 0: cell.paragraphs[0].runs[0].font.name = "Consolas"
caption("Table", "Per-entity logic and register usage from the synthesis hierarchy.")
P("The numbers line up with the design intent. The controller is the largest block at 37 logic cells "
  "and 13 registers, which is what an eight-state machine with a countdown and a latch should cost. The "
  "register file is tiny — 4 cells and 12 registers, the 12 being the two 4-bit words plus the 4-bit "
  "registered output — and it reports zero memory bits, confirming the earlier point that the tool maps "
  "such a small array into fabric rather than an M9K. Each display decoder is a flat 7-cell lookup with "
  "no registers. With nothing using the DSP or block-RAM resources and under one percent of the logic "
  "occupied, the part is almost entirely empty, and the 250 MHz restricted Fmax leaves a five-times "
  "margin over the 50 MHz it actually runs at.")

H2("4.3 Physical FPGA Deployment Validation")
P("After simulation the bitstream was programmed onto the DE2-115 over the USB-Blaster JTAG link and the "
  "behaviour was checked live. With the switches set to a sample NS/EW timing, the red LEDs stepped "
  "through the green/yellow/red sequence for each road while HEX1:HEX0 counted the phase down and HEX2 "
  "tracked the state code 0–7. Pressing KEY[0] lit the pending LED immediately and produced a walk phase "
  "at the next all-red point; holding KEY[1] dropped everything to red and lit the emergency LED, and "
  "releasing it resumed the interrupted phase. The photographs below should capture the board in those "
  "distinct modes so the LED and HEX states can be read directly.")
for lab, fn in [("normal NS-green phase","board_normal.jpg"),
                ("pedestrian walk active","board_walk.jpg"),
                ("emergency override (all-red)","board_emerg.jpg")]:
    placeholder(f"insert board photo — {lab} (figures/{fn})")
    caption("Figure", f"DE2-115 on-board validation — {lab}.")
doc.add_page_break()

# ============================================================ CH 5
H1("Chapter 5: Engineering Applications & Impact")
H2("5.1 Real-World Deployment Scenarios")
P("As it stands the controller is a self-contained intersection sequencer that needs nothing beyond the "
  "board, which makes it a natural fit for a few real settings. The most immediate is teaching and "
  "prototyping: the programmable green times, the live countdown and the two interactive buttons make it "
  "a hands-on demonstration of HLSM design, controller/datapath separation and on-chip memory, and "
  "because the safety intervals are fixed in the RTL a student cannot accidentally configure an unsafe "
  "junction from the switches. Beyond the lab, the same logic suits low-traffic private installations — "
  "an estate access road, a car-park entrance, a single signalised site crossing or a school crossing — "
  "where a full commercial controller is overkill but deterministic timing and a guaranteed pedestrian "
  "window still matter. In each of those cases the operator can tune the two green durations to the local "
  "flow from the front panel and leave the clearance timing alone, and the emergency input gives a way to "
  "force the junction clear for a response vehicle.")
P("The structure also makes the design easy to grow into a larger deployment. Because the timing values "
  "already come from an addressed memory rather than from constants, extending the register file and "
  "adding states is enough to handle more approaches or a turn phase, and the strict separation between "
  "the FSM and the datapath means a vehicle-detection sensor could feed the controller as another status "
  "input without disturbing the existing memory or display paths.")
H2("5.2 Performance Value Addition")
P("Set against a microcontroller doing the same job, the hardware version wins on the things that are "
  "hard to retrofit in software. Execution is concurrent and fixed-latency: the divider, memory, FSM and "
  "all three decoders advance together on the clock edge, so the response to a button or a tick does not "
  "depend on where a program counter happens to be, and there is no interrupt-latency or polling jitter to "
  "bound. That determinism is the safety argument — a clearance interval enforced by synchronous counter "
  "logic cannot be stretched or skipped by a software path that took too long. The dependability story is "
  "helped further by keeping the safety constants in the RTL and the emergency override in the output "
  "stage, so neither can be defeated by a bad configuration. On power, a design that fills under one "
  "percent of a small Cyclone IV E and uses no DSP or block RAM draws very little, and on headroom the "
  "250 MHz restricted Fmax against a 50 MHz operating clock means there is enormous timing slack to absorb "
  "future logic. A software implementation can match the function, but matching the guaranteed timing and "
  "the parallelism at the same low power is exactly where dedicated hardware pulls ahead.")
doc.add_page_break()

# ============================================================ CH 6
H1("Chapter 6: Conclusion & Future Outlook")
H2("6.1 Technical Summary")
P("The project set out to build a four-way intersection controller as an eight-state HLSM with "
  "programmable green timing, fixed safety clearances, a latched pedestrian path and an emergency "
  "override, and to keep the control unit and the datapath structurally distinct. All of those objectives "
  "from Chapter 1 were met. The green durations are read at run time from a two-entry register file driven "
  "by the slide switches; yellow, all-red and walk stay fixed in the RTL; the pedestrian request is "
  "latched and served at the next all-red point; and the emergency override forces all-red purely through "
  "the output decoder without disturbing the state register or countdown. The 1 Hz tick divider lets the "
  "FSM count in whole seconds and lets us compress simulation time by changing a single generic. The "
  "design verified cleanly against five self-checking scenarios in ModelSim and behaved identically on the "
  "DE2-115 hardware, and it does all this in 117 logic elements, 57 registers, no DSP and no block RAM, "
  "with a comfortable five-times timing margin over the board clock. In short the RTL parameters and the "
  "hardware targets we defined at the start were achieved without compromise.")
H2("6.2 Future System Enhancements")
P("There are a few honest limitations and some clear next steps. The most obvious is scale: the design "
  "handles one isolated junction with two vehicle phases, so a real corridor would want more approaches, "
  "dedicated turn phases and ideally coordination between adjacent junctions. Because the timing already "
  "lives in memory, the cleanest path is to widen the register file and add the corresponding states "
  "rather than rework the logic. A second limitation is that the green times are operator-set rather than "
  "demand-driven; adding vehicle-detection inputs and letting the controller pick a duration from sensed "
  "density would turn it into an adaptive controller, and the controller/datapath split means that sensor "
  "block can be added as a new status source without touching the existing paths. There is also a clock-"
  "domain point to keep in mind if external sensors or a serial link are added later: those inputs would "
  "need proper synchronisers before they reach the FSM, in the same spirit as the pedestrian latch. "
  "Finally, if the memory were ever scaled up to justify a real M9K block, moving to a true dual-port "
  "configuration would let reads and writes proceed without any of the address-timing care we take today. "
  "None of these are blocked by the current architecture, which was part of the point of keeping it clean.")
doc.add_page_break()

# ============================================================ CH 7
H1("Chapter 7: References & Appendix")
H2("7.1 References")
refs = [
 'M. F. Mohamad Hadis, et al., "Design and implementation of smart traffic light controller with '
 'emergency vehicle detection on FPGA," International Journal of Reconfigurable and Embedded Systems '
 '(IJRES), vol. 13, no. 1, pp. 119–128, 2024.',
 'S. L. Mohd Hassan, N. A. Shamsuddin, I. S. Abdul Halim and A. Saparon, "FPGA-Based Emergency Traffic '
 'Light Controller System with IoT Application," ELEKTRIKA — Journal of Electrical Engineering, vol. 20, '
 'no. 2-2, pp. 103–107, 2021.',
 'A. Devipriya, G. Harsha, N. A. Reddy, V. Srinivas and R. Devanathan, "RTL Design and Logic Synthesis of '
 'Traffic Light Controller for 45 nm Technology," in Proc. 2022 3rd Int. Conf. for Emerging Technology '
 '(INCET), 2022, pp. 1–5, doi: 10.1109/INCET54531.2022.9824833.',
 'Authors of IEEE Conf. Publ., "Design and Implementation of Verilog Traffic Light Switching System for '
 'T-Intersection on FPGA," in Proc. IEEE Int. Conf., 2024, IEEE Xplore document 10420158.',
 'A. Klimowicz and T. Grzes, "Combined State Merging and Splitting Procedure for Low Power Implementations '
 'of Finite State Machines," in Advances in Systems Engineering (ICSEng 2021), Lecture Notes in Networks '
 'and Systems, vol. 364, Cham, Switzerland: Springer, 2022, pp. 190–199, doi: 10.1007/978-3-030-92604-5_17.',
 'Terasic Technologies, DE2-115 Development and Education Board User Manual, Terasic, 2013.',
 'Intel/Altera Corporation, Cyclone IV Device Handbook (EP4CE115 device data), 2016.',
]
for i, r in enumerate(refs, start=1):
    p = doc.add_paragraph()
    p.paragraph_format.left_indent = Inches(0.4)
    p.paragraph_format.first_line_indent = Inches(-0.4)
    p.add_run(f"[{i}]  ").bold = True
    p.add_run(r)

H2("7.2 Appendix — Core VHDL Source Code Listings")
P("The primary design entities are listed below. TrafficController.vhd is the control unit (FSM), "
  "SRAM.vhd is the datapath register file, and top_level.vhd is the root that binds the control unit, "
  "the datapath, the clock divider, the switch-loader and the display decoders together.")
code_block(os.path.join(SRC, "TrafficController.vhd"), "Control unit — TrafficController.vhd")
code_block(os.path.join(SRC, "SRAM.vhd"),              "Datapath register file — SRAM.vhd")
code_block(os.path.join(SRC, "top_level.vhd"),         "Top-level integration — top_level.vhd")

out = os.path.join(HERE, "CEP_Report_TrafficController.docx")
doc.save(out)
print("saved", out)
