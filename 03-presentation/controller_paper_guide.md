# CONTROLLER (Control Unit) — How to draw it on paper

This guide helps you draw the control unit by hand. The controller is the
TrafficController FSM. You draw it in two parts:

  PART A — the BLOCK view (a box with inputs on the left and outputs on the right).
           Use this for the "controller vs datapath" partition picture.
  PART B — the STATE DIAGRAM (8 circles + arrows). Use this to show the behaviour.

Bit widths: [2:0] = 3 wires, [0:0] = 1 wire.

Convention:
  - INPUTS come in from the LEFT (these are STATUS lines from the datapath +
    real button/clock pins).
  - OUTPUTS go out to the RIGHT (these are CONTROL lines to the datapath +
    LED pins).


==================================================================
PART A — BLOCK VIEW  (draw one big rectangle: "Controller / Control Unit")
==================================================================

INPUTS  (draw arrows entering the LEFT side):
   - Clock            [0:0]   (CLOCK_50 pin)
   - Reset            [0:0]   (pin)
   - tick             [0:0]   (STATUS from datapath Clk-Div: 1 pulse per second)
   - green_time       [3:0]   (STATUS from datapath SRAM: the loaded green seconds)
   - KEY_ped          [0:0]   (button KEY[0], active-low: 0 = pressed)
   - KEY_emerg        [0:0]   (button KEY[1], active-low: 0 = pressed)
   (the count compares cnt_eq_1 / cnt_eq_0 are derived inside from count;
    in this design the controller holds the count itself, see note below)

OUTPUTS  (draw arrows leaving the RIGHT side):
   To the DATAPATH (control lines):
     - Read           [0:0]   (SRAM read enable, kept = 1)
     - Read_Addr      [0:0]   (which SRAM word to read: 0 = NS, 1 = EW)
   To the BOARD LEDs (pins):
     - ns_lights      [2:0]   (NS signal: bit0=green, bit1=yellow, bit2=red)
     - ew_lights      [2:0]   (EW signal: bit0=green, bit1=yellow, bit2=red)
     - ped_walk       [0:0]   (LEDR[6] walk light)
     - ped_pending    [0:0]   (LEDR[7] a request is waiting)
     - emerg_active   [0:0]   (LEDR[9] emergency is on)
   To the DISPLAY datapath:
     - count_out      [3:0]   (remaining seconds, to the digit split)
     - state_code     [2:0]   (current state number 0..7, to HEX2)

INSIDE the controller box, draw three small sub-boxes (the 3 processes):
   (1) "State register + count + ped_req"   (clocked, on rising edge of Clock)
         holds:  current_state [2:0]  (8 states)
                 count         [3:0]  (the down-counter)
                 ped_req       [0:0]  (1-bit pedestrian latch)
   (2) "Next-state logic"   (combinational) -> decides next_state
   (3) "Output decoder"     (combinational) -> drives all the OUTPUTS above

NOTE on count: in your VHDL the count register actually lives inside the
controller (Process 1). For the partition drawing you may show it either inside
the controller OR pulled out into the datapath as "count reg" — both are valid.
Pick one and stay consistent. The datapath guide draws it in the datapath.


==================================================================
PART B — STATE DIAGRAM  (8 circles)
==================================================================
Draw 8 circles. Inside each write the code, the name, and its duration.

   S0  NS Green   (load SW[3:0], i.e. green_time at addr 0)
   S1  NS Yellow  (3 s, fixed)
   S2  All-Red 1  (2 s, fixed)        <-- decision point
   S3  EW Green   (load SW[7:4], i.e. green_time at addr 1)
   S4  EW Yellow  (3 s, fixed)
   S5  All-Red 2  (2 s, fixed)        <-- decision point
   S6  Ped Walk   (6 s, fixed, ped_walk = 1)
   S7  Ped Clear  (2 s, fixed)

Binary encoding (write next to each circle):
   S0=000  S1=001  S2=010  S3=011  S4=100  S5=101  S6=110  S7=111

Start arrow: from "Reset" into S0.

ARROWS between circles (label = the condition that fires the move).
Every move only happens at a tick when the countdown reaches its last second:

   S0 --[count=1]--> S1
   S1 --[count=1]--> S2
   S2 --[count=1 AND ped_req=0]--> S3      (no pedestrian -> normal cycle)
   S2 --[count=1 AND ped_req=1]--> S6      (pedestrian waiting -> go to walk)
   S3 --[count=1]--> S4
   S4 --[count=1]--> S5
   S5 --[count=1 AND ped_req=0]--> S0      (no pedestrian -> back to NS)
   S5 --[count=1 AND ped_req=1]--> S6      (pedestrian waiting -> go to walk)
   S6 --[count=1]--> S7
   S7 --[count=1]--> S0

So the ONLY branches are at S2 and S5 (the two all-red states).


==================================================================
WHAT EACH STATE OUTPUTS  (write these beside each circle, like the
textbook "Init1: A_s=0, A_We=1 ..." style)
==================================================================
Light code reminder:  "001"=green  "010"=yellow  "100"=red

 S0 NS Green : ns="001" ew="100"  Read_Addr=0  state_code=000  count<=green_time
 S1 NS Yellow: ns="010" ew="100"  Read_Addr=1  state_code=001  count<=3
 S2 All-Red 1: ns="100" ew="100"  Read_Addr=1  state_code=010  count<=2
 S3 EW Green : ns="100" ew="001"  Read_Addr=1  state_code=011  count<=green_time
 S4 EW Yellow: ns="100" ew="010"  Read_Addr=0  state_code=100  count<=3
 S5 All-Red 2: ns="100" ew="100"  Read_Addr=0  state_code=101  count<=2
 S6 Ped Walk : ns="100" ew="100"  Read_Addr=0  state_code=110  count<=6  ped_walk=1
 S7 Ped Clear: ns="100" ew="100"  Read_Addr=0  state_code=111  count<=2

In every state also (defaults): Read=1, ped_pending=ped_req, count_out=count.
Green guard: if green_time = 0000 then load count<=0001 instead (1 s minimum).


==================================================================
THE TWO SPECIAL INPUTS (draw as notes/boxes near the diagram)
==================================================================
PEDESTRIAN (KEY_ped / KEY[0]):
   - When KEY_ped = 0 (pressed), set the latch ped_req = 1 immediately and
     light ped_pending (LEDR[7]). Do NOT change the current state yet.
   - ped_req is read only at S2 and S5. If set, the FSM jumps to S6 (walk).
   - Entering S6 clears ped_req back to 0 (request served).

EMERGENCY (KEY_emerg / KEY[1]):
   - This is NOT a state. Draw it as an overlay box on the output decoder.
   - When KEY_emerg = 0 (held): force ns="100", ew="100" (all red),
     ped_walk=0, emerg_active=1.
   - The state register and count are NOT touched, so when the key is released
     the FSM continues from exactly where it was.


==================================================================
RESET / ILLEGAL STATES
==================================================================
 - On Reset = 1: current_state <= S0, count <= 0, ped_req <= 0.
 - There are only 8 legal state codes (an 8-value type), and the next-state
   logic covers all of them, so the machine cannot land in an illegal state.
 - Reset is the guaranteed recovery point.
