# DATAPATH — How to draw it on paper

This is a step-by-step drawing guide. Each block below is a rectangle you draw.
For every block you are told: the LABEL to write inside it, the INPUTS (draw arrows
coming IN, usually from the left/top) and the OUTPUTS (arrows going OUT, to the
right/bottom). Bit widths are written like [3:0] (4 wires) or [0:0] (1 wire).

Convention while drawing:
  - Control signals come FROM the controller  -> draw them entering from the LEFT.
  - Status signals go BACK to the controller   -> draw them leaving to the LEFT (dashed).
  - Real FPGA pins enter from the TOP and leave from the BOTTOM.
  - Put the data flow left-to-right where you can.

Paper layout (rough positions, draw a big rectangle "Datapath (DP)" around all of it):

      TOP pins:  CLOCK_50            SW[7:0]
                    |                   |
   +----------------------------------------------------+
   |  [1 Clk-Div]        [3 SRAM / Register File]        |
   |                                                     |
   |  [2 Sw-Loader]      [4 Cnt-Mux] -> [5 Count reg]    |
   |                          ^             |            |
   |  [7 Comparator] <--------+         [6 Decrementer]  |
   |                                                     |
   |  [8 Digit split] -> [9 three Seven-Seg decoders]    |
   +----------------------------------------------------+
      BOTTOM pins: HEX0  HEX1  HEX2


==================================================================
BLOCK 1 — CLOCK DIVIDER  (a counter)
==================================================================
Draw: rectangle, write inside  "Clk-Div  counter (/50,000,000)"
INPUTS  (from top/left):
   - CLOCK_50            [0:0]   (FPGA pin, 50 MHz)
   - Reset              [0:0]   (FPGA pin)
OUTPUT  (to the right, this is a STATUS line to the controller):
   - tick               [0:0]   (one pulse high for 1 clock, every 1 second)
Inside note: it holds a hidden counter "clk_counter" that counts 0..49,999,999
            and makes tick = 1 for one cycle when it rolls over.


==================================================================
BLOCK 2 — SWITCH LOADER  (toggle flip-flop + selector)
==================================================================
Draw: rectangle, write inside  "Sw-Loader (toggle FF + 2:1 select)"
INPUTS:
   - CLOCK_50           [0:0]
   - Reset              [0:0]
   - SW[3:0]            [3:0]   (NS green seconds)
   - SW[7:4]            [3:0]   (EW green seconds)
OUTPUTS (these go INTO the SRAM write port, Block 3):
   - Write_Addr         [0:0]   ("0" then "1", flips every clock)
   - Data_in            [3:0]   (the selected switch nibble)
   - Write = '1'        [0:0]   (write enable, always on)
Inside note: a 1-bit flip-flop "sw_toggle" flips each clock. When it is 0 it sends
            address 0 + SW[3:0]; when it is 1 it sends address 1 + SW[7:4].


==================================================================
BLOCK 3 — SRAM / REGISTER FILE  (2 words x 4 bits)  <-- the RAM
==================================================================
Draw: rectangle, write inside  "SRAM  2 x 4-bit"
INPUTS (left side):
   - Clock              [0:0]   <- CLOCK_50
   - Enable = '1'       [0:0]
   - Write              [0:0]   <- from Sw-Loader (Block 2)
   - Write_Addr         [0:0]   <- from Sw-Loader (Block 2)
   - Data_in            [3:0]   <- from Sw-Loader (Block 2)
   - Read               [0:0]   <- CONTROL line from controller
   - Read_Addr          [0:0]   <- CONTROL line from controller
OUTPUT (right side):
   - Data_out           [3:0]   -> this wire is called  green_time
                                   (goes to Block 4 AND back to the controller)
Inside note: word 0 = NS green seconds, word 1 = EW green seconds.
            Read port is registered, so green_time appears 1 clock after Read_Addr.


==================================================================
BLOCK 4 — COUNT LOAD MUX  (chooses what to load into the counter)
==================================================================
Draw: a trapezoid/box, write inside  "Cnt-Mux 5:1"
INPUTS (the things it can pick from):
   - green_time         [3:0]   <- from SRAM (Block 3)
   - constant 0011 (=3) [3:0]   (yellow time)
   - constant 0010 (=2) [3:0]   (all-red / ped-clear time)
   - constant 0110 (=6) [3:0]   (walk time)
   - count - 1          [3:0]   <- from Decrementer (Block 6)
   - (guard 0001 =1 when green_time = 0)
SELECT input:
   - cnt_sel            <- CONTROL line from controller (which value to load)
OUTPUT:
   - load_value         [3:0]   -> into Count register (Block 5)


==================================================================
BLOCK 5 — COUNT REGISTER  (4-bit down-counter register)
==================================================================
Draw: rectangle, write inside  "count reg  4-bit"
INPUTS (left side):
   - Clock              [0:0]   <- CLOCK_50
   - enable = tick      [0:0]   <- from Clk-Div (Block 1)  (only updates on a tick)
   - load_value         [3:0]   <- from Cnt-Mux (Block 4)
   - Reset              [0:0]
OUTPUT (right side):
   - count              [3:0]   -> goes to: Decrementer, Comparator, Display split,
                                   and is sent to controller as count_out


==================================================================
BLOCK 6 — DECREMENTER  (subtract 1)
==================================================================
Draw: small box, write inside  "count - 1"
INPUT:
   - count              [3:0]   <- from Count register (Block 5)
OUTPUT:
   - count_minus_1      [3:0]   -> back into Cnt-Mux (Block 4)


==================================================================
BLOCK 7 — COMPARATOR  (status to controller)
==================================================================
Draw: box, write inside  "Cmp:  count=1?  count=0?"
INPUT:
   - count              [3:0]   <- from Count register (Block 5)
OUTPUTS (STATUS lines back to controller, draw dashed to the LEFT):
   - cnt_eq_1           [0:0]   (1 when count = 0001)
   - cnt_eq_0           [0:0]   (1 when count = 0000)


==================================================================
BLOCK 8 — DIGIT SPLIT  (make ones and tens for the display)
==================================================================
Draw: box, write inside  "Digit split (ones / tens)"
INPUTS:
   - count              [3:0]   <- from Count register (Block 5)
   - state_code         [2:0]   <- CONTROL line from controller
OUTPUTS:
   - ones      [3:0] = count
   - tens      [3:0] = 0000 if count <= 9, else 0001
   - state_dig [3:0] = '0' & state_code


==================================================================
BLOCK 9 — SEVEN-SEGMENT DECODERS  (three identical ROMs)
==================================================================
Draw: three small boxes, each labelled  "7-seg ROM"
9a:  IN ones[3:0]      -> OUT HEX0[6:0]   (BOTTOM pin)
9b:  IN tens[3:0]      -> OUT HEX1[6:0]   (BOTTOM pin)
9c:  IN state_dig[3:0] -> OUT HEX2[6:0]   (BOTTOM pin)
Inside note: outputs are active-low (a 0 lights the segment, common-anode display).


==================================================================
WIRE LIST (every connection, so nothing is missed)
==================================================================
 CLOCK_50  -> Clk-Div, Sw-Loader, SRAM.Clock, Count reg
 Reset     -> Clk-Div, Sw-Loader, Count reg
 SW[7:0]   -> Sw-Loader
 Clk-Div.tick        -> Count reg.enable
 Sw-Loader.Write     -> SRAM.Write
 Sw-Loader.Write_Addr-> SRAM.Write_Addr
 Sw-Loader.Data_in   -> SRAM.Data_in
 controller.Read     -> SRAM.Read            (CONTROL, from left)
 controller.Read_Addr-> SRAM.Read_Addr       (CONTROL, from left)
 SRAM.Data_out (green_time) -> Cnt-Mux  AND  -> controller   (STATUS, dashed)
 controller.cnt_sel  -> Cnt-Mux.select       (CONTROL, from left)
 Cnt-Mux.load_value  -> Count reg.load
 Count reg.count     -> Decrementer, Comparator, Digit split, controller.count_out
 Decrementer.out     -> Cnt-Mux
 Comparator.cnt_eq_1 -> controller            (STATUS, dashed)
 Comparator.cnt_eq_0 -> controller            (STATUS, dashed)
 controller.state_code -> Digit split         (CONTROL, from left)
 Digit split.ones      -> 7-seg ROM -> HEX0   (BOTTOM pin)
 Digit split.tens      -> 7-seg ROM -> HEX1   (BOTTOM pin)
 Digit split.state_dig -> 7-seg ROM -> HEX2   (BOTTOM pin)
