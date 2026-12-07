-- Copyright (C) 2025  Altera Corporation. All rights reserved.
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, the Altera Quartus Prime License Agreement,
-- the Altera IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Altera and sold by Altera or its authorized distributors.  Please
-- refer to the Altera Software License Subscription Agreements 
-- on the Quartus Prime software download page.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 25.1std.0 Build 1129 10/21/2025 SC Lite Edition"

-- DATE "06/17/2026 01:59:47"

-- 
-- Device: Altera EP4CE115F29C7 Package FBGA780
-- 

-- 
-- This VHDL file should be used for Questa Altera FPGA (VHDL) only
-- 

LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	hard_block IS
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic
	);
END hard_block;

-- Design Ports Information
-- ~ALTERA_ASDO_DATA1~	=>  Location: PIN_F4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_FLASH_nCE_nCSO~	=>  Location: PIN_E2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_DCLK~	=>  Location: PIN_P3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_DATA0~	=>  Location: PIN_N7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_nCEO~	=>  Location: PIN_P28,	 I/O Standard: 2.5 V,	 Current Strength: 8mA


ARCHITECTURE structure OF hard_block IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL \~ALTERA_ASDO_DATA1~~padout\ : std_logic;
SIGNAL \~ALTERA_FLASH_nCE_nCSO~~padout\ : std_logic;
SIGNAL \~ALTERA_DATA0~~padout\ : std_logic;
SIGNAL \~ALTERA_ASDO_DATA1~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_FLASH_nCE_nCSO~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_DATA0~~ibuf_o\ : std_logic;

BEGIN

ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
END structure;


LIBRARY ALTERA;
LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	top_level IS
    PORT (
	CLOCK_50 : IN std_logic;
	Reset : IN std_logic;
	KEY : IN std_logic_vector(1 DOWNTO 0);
	SW : IN std_logic_vector(7 DOWNTO 0);
	LEDR : BUFFER std_logic_vector(8 DOWNTO 0);
	HEX0 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX1 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX2 : BUFFER std_logic_vector(6 DOWNTO 0)
	);
END top_level;

-- Design Ports Information
-- LEDR[0]	=>  Location: PIN_G19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[1]	=>  Location: PIN_F19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[2]	=>  Location: PIN_E19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[3]	=>  Location: PIN_F21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[4]	=>  Location: PIN_F18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[5]	=>  Location: PIN_E18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[6]	=>  Location: PIN_J19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[7]	=>  Location: PIN_H19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[8]	=>  Location: PIN_J17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[0]	=>  Location: PIN_G18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[1]	=>  Location: PIN_F22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[2]	=>  Location: PIN_E17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[3]	=>  Location: PIN_L26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[4]	=>  Location: PIN_L25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[5]	=>  Location: PIN_J22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[6]	=>  Location: PIN_H22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[0]	=>  Location: PIN_M24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[1]	=>  Location: PIN_Y22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[2]	=>  Location: PIN_W21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[3]	=>  Location: PIN_W22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[4]	=>  Location: PIN_W25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[5]	=>  Location: PIN_U23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[6]	=>  Location: PIN_U24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[0]	=>  Location: PIN_AA25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[1]	=>  Location: PIN_AA26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[2]	=>  Location: PIN_Y25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[3]	=>  Location: PIN_W26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[4]	=>  Location: PIN_Y26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[5]	=>  Location: PIN_W27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[6]	=>  Location: PIN_W28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[1]	=>  Location: PIN_M21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK_50	=>  Location: PIN_Y2,	 I/O Standard: 3.3-V LVTTL,	 Current Strength: Default
-- Reset	=>  Location: PIN_Y23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_M23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_AB27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_AB28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_AB26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AD27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_AD26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AC27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_AC26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_AC28,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF top_level IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_CLOCK_50 : std_logic;
SIGNAL ww_Reset : std_logic;
SIGNAL ww_KEY : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_SW : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_LEDR : std_logic_vector(8 DOWNTO 0);
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL \CLOCK_50~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \LEDR[0]~output_o\ : std_logic;
SIGNAL \LEDR[1]~output_o\ : std_logic;
SIGNAL \LEDR[2]~output_o\ : std_logic;
SIGNAL \LEDR[3]~output_o\ : std_logic;
SIGNAL \LEDR[4]~output_o\ : std_logic;
SIGNAL \LEDR[5]~output_o\ : std_logic;
SIGNAL \LEDR[6]~output_o\ : std_logic;
SIGNAL \LEDR[7]~output_o\ : std_logic;
SIGNAL \LEDR[8]~output_o\ : std_logic;
SIGNAL \HEX0[0]~output_o\ : std_logic;
SIGNAL \HEX0[1]~output_o\ : std_logic;
SIGNAL \HEX0[2]~output_o\ : std_logic;
SIGNAL \HEX0[3]~output_o\ : std_logic;
SIGNAL \HEX0[4]~output_o\ : std_logic;
SIGNAL \HEX0[5]~output_o\ : std_logic;
SIGNAL \HEX0[6]~output_o\ : std_logic;
SIGNAL \HEX1[0]~output_o\ : std_logic;
SIGNAL \HEX1[1]~output_o\ : std_logic;
SIGNAL \HEX1[2]~output_o\ : std_logic;
SIGNAL \HEX1[3]~output_o\ : std_logic;
SIGNAL \HEX1[4]~output_o\ : std_logic;
SIGNAL \HEX1[5]~output_o\ : std_logic;
SIGNAL \HEX1[6]~output_o\ : std_logic;
SIGNAL \HEX2[0]~output_o\ : std_logic;
SIGNAL \HEX2[1]~output_o\ : std_logic;
SIGNAL \HEX2[2]~output_o\ : std_logic;
SIGNAL \HEX2[3]~output_o\ : std_logic;
SIGNAL \HEX2[4]~output_o\ : std_logic;
SIGNAL \HEX2[5]~output_o\ : std_logic;
SIGNAL \HEX2[6]~output_o\ : std_logic;
SIGNAL \CLOCK_50~input_o\ : std_logic;
SIGNAL \CLOCK_50~inputclkctrl_outclk\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \Reset~input_o\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \sig_data_in~2_combout\ : std_logic;
SIGNAL \U1|tmp_ram~12feeder_combout\ : std_logic;
SIGNAL \sig_write_addr[0]~feeder_combout\ : std_logic;
SIGNAL \U1|tmp_ram~12_q\ : std_logic;
SIGNAL \U2|current_state.st_ns_yellow~0_combout\ : std_logic;
SIGNAL \U2|current_state.st_ns_yellow~q\ : std_logic;
SIGNAL \U2|current_state.st_all_red_1~q\ : std_logic;
SIGNAL \U2|next_state.st_ew_green~0_combout\ : std_logic;
SIGNAL \U2|current_state.st_ew_green~q\ : std_logic;
SIGNAL \U2|WideOr8~0_combout\ : std_logic;
SIGNAL \U1|tmp_ram~8feeder_combout\ : std_logic;
SIGNAL \U1|tmp_ram~8_q\ : std_logic;
SIGNAL \U1|tmp_ram~16_combout\ : std_logic;
SIGNAL \U1|Data_out[2]~reg0_q\ : std_logic;
SIGNAL \U2|current_state.st_ew_yellow~q\ : std_logic;
SIGNAL \U2|current_state.st_all_red_2~q\ : std_logic;
SIGNAL \U2|next_state.st_ped_walk~0_combout\ : std_logic;
SIGNAL \U2|current_state.st_ped_walk~q\ : std_logic;
SIGNAL \U2|count~16_combout\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \sig_data_in~1_combout\ : std_logic;
SIGNAL \U1|tmp_ram~13feeder_combout\ : std_logic;
SIGNAL \U1|tmp_ram~13_q\ : std_logic;
SIGNAL \U1|tmp_ram~9feeder_combout\ : std_logic;
SIGNAL \U1|tmp_ram~9_q\ : std_logic;
SIGNAL \U1|tmp_ram~15_combout\ : std_logic;
SIGNAL \U1|Data_out[3]~reg0_q\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \sig_data_in~0_combout\ : std_logic;
SIGNAL \U1|tmp_ram~6feeder_combout\ : std_logic;
SIGNAL \U1|tmp_ram~6_q\ : std_logic;
SIGNAL \U1|tmp_ram~10feeder_combout\ : std_logic;
SIGNAL \U1|tmp_ram~10_q\ : std_logic;
SIGNAL \U1|tmp_ram~14_combout\ : std_logic;
SIGNAL \U1|Data_out[0]~reg0_q\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \sig_data_in~3_combout\ : std_logic;
SIGNAL \U1|tmp_ram~11feeder_combout\ : std_logic;
SIGNAL \U1|tmp_ram~11_q\ : std_logic;
SIGNAL \U1|tmp_ram~7feeder_combout\ : std_logic;
SIGNAL \U1|tmp_ram~7_q\ : std_logic;
SIGNAL \U1|tmp_ram~17_combout\ : std_logic;
SIGNAL \U1|Data_out[1]~reg0_q\ : std_logic;
SIGNAL \U2|count~5_combout\ : std_logic;
SIGNAL \U2|count[3]~11_combout\ : std_logic;
SIGNAL \U2|count~4_combout\ : std_logic;
SIGNAL \U2|count[3]~10_combout\ : std_logic;
SIGNAL \U2|count~12_combout\ : std_logic;
SIGNAL \U2|count~13_combout\ : std_logic;
SIGNAL \Add0~1\ : std_logic;
SIGNAL \Add0~2_combout\ : std_logic;
SIGNAL \Add0~3\ : std_logic;
SIGNAL \Add0~4_combout\ : std_logic;
SIGNAL \Add0~5\ : std_logic;
SIGNAL \Add0~6_combout\ : std_logic;
SIGNAL \Add0~7\ : std_logic;
SIGNAL \Add0~8_combout\ : std_logic;
SIGNAL \Add0~9\ : std_logic;
SIGNAL \Add0~10_combout\ : std_logic;
SIGNAL \Add0~11\ : std_logic;
SIGNAL \Add0~12_combout\ : std_logic;
SIGNAL \Add0~13\ : std_logic;
SIGNAL \Add0~14_combout\ : std_logic;
SIGNAL \clk_counter~11_combout\ : std_logic;
SIGNAL \Add0~15\ : std_logic;
SIGNAL \Add0~16_combout\ : std_logic;
SIGNAL \Add0~17\ : std_logic;
SIGNAL \Add0~18_combout\ : std_logic;
SIGNAL \Equal0~5_combout\ : std_logic;
SIGNAL \Equal0~6_combout\ : std_logic;
SIGNAL \Equal0~7_combout\ : std_logic;
SIGNAL \Add0~19\ : std_logic;
SIGNAL \Add0~20_combout\ : std_logic;
SIGNAL \Add0~21\ : std_logic;
SIGNAL \Add0~22_combout\ : std_logic;
SIGNAL \Add0~23\ : std_logic;
SIGNAL \Add0~24_combout\ : std_logic;
SIGNAL \clk_counter~10_combout\ : std_logic;
SIGNAL \Add0~25\ : std_logic;
SIGNAL \Add0~26_combout\ : std_logic;
SIGNAL \clk_counter~9_combout\ : std_logic;
SIGNAL \Add0~27\ : std_logic;
SIGNAL \Add0~28_combout\ : std_logic;
SIGNAL \clk_counter~8_combout\ : std_logic;
SIGNAL \Add0~29\ : std_logic;
SIGNAL \Add0~30_combout\ : std_logic;
SIGNAL \clk_counter~7_combout\ : std_logic;
SIGNAL \Add0~31\ : std_logic;
SIGNAL \Add0~32_combout\ : std_logic;
SIGNAL \Add0~33\ : std_logic;
SIGNAL \Add0~34_combout\ : std_logic;
SIGNAL \clk_counter~6_combout\ : std_logic;
SIGNAL \Add0~35\ : std_logic;
SIGNAL \Add0~36_combout\ : std_logic;
SIGNAL \Add0~37\ : std_logic;
SIGNAL \Add0~38_combout\ : std_logic;
SIGNAL \clk_counter~5_combout\ : std_logic;
SIGNAL \Add0~39\ : std_logic;
SIGNAL \Add0~40_combout\ : std_logic;
SIGNAL \clk_counter~4_combout\ : std_logic;
SIGNAL \Add0~41\ : std_logic;
SIGNAL \Add0~42_combout\ : std_logic;
SIGNAL \clk_counter~3_combout\ : std_logic;
SIGNAL \Add0~43\ : std_logic;
SIGNAL \Add0~44_combout\ : std_logic;
SIGNAL \clk_counter~2_combout\ : std_logic;
SIGNAL \Add0~45\ : std_logic;
SIGNAL \Add0~46_combout\ : std_logic;
SIGNAL \clk_counter~1_combout\ : std_logic;
SIGNAL \Add0~47\ : std_logic;
SIGNAL \Add0~48_combout\ : std_logic;
SIGNAL \Add0~49\ : std_logic;
SIGNAL \Add0~50_combout\ : std_logic;
SIGNAL \clk_counter~0_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Equal0~2_combout\ : std_logic;
SIGNAL \Equal0~3_combout\ : std_logic;
SIGNAL \Equal0~4_combout\ : std_logic;
SIGNAL \Equal0~8_combout\ : std_logic;
SIGNAL \sig_tick~feeder_combout\ : std_logic;
SIGNAL \sig_tick~q\ : std_logic;
SIGNAL \U2|count~21_combout\ : std_logic;
SIGNAL \U2|count~19_combout\ : std_logic;
SIGNAL \U2|count~20_combout\ : std_logic;
SIGNAL \U2|Equal0~1_combout\ : std_logic;
SIGNAL \U2|count~7_combout\ : std_logic;
SIGNAL \U2|count~6_combout\ : std_logic;
SIGNAL \U2|count[3]~8_combout\ : std_logic;
SIGNAL \U2|count~9_combout\ : std_logic;
SIGNAL \U2|count~17_combout\ : std_logic;
SIGNAL \U2|count~15_combout\ : std_logic;
SIGNAL \U2|count~14_combout\ : std_logic;
SIGNAL \U2|count~18_combout\ : std_logic;
SIGNAL \U2|Equal0~0_combout\ : std_logic;
SIGNAL \U2|current_state~12_combout\ : std_logic;
SIGNAL \U2|ped_req~0_combout\ : std_logic;
SIGNAL \U2|ped_req~q\ : std_logic;
SIGNAL \U2|current_state.st_ped_clear~q\ : std_logic;
SIGNAL \U2|Selector4~0_combout\ : std_logic;
SIGNAL \U2|current_state.st_ns_green~q\ : std_logic;
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \U2|ns_lights[0]~0_combout\ : std_logic;
SIGNAL \U2|ns_lights[1]~1_combout\ : std_logic;
SIGNAL \U2|ns_lights[2]~2_combout\ : std_logic;
SIGNAL \U2|ew_lights[0]~0_combout\ : std_logic;
SIGNAL \U2|ew_lights[1]~1_combout\ : std_logic;
SIGNAL \U2|ew_lights[2]~2_combout\ : std_logic;
SIGNAL \U2|ped_walk~0_combout\ : std_logic;
SIGNAL \U3|Mux6~0_combout\ : std_logic;
SIGNAL \U3|Mux5~0_combout\ : std_logic;
SIGNAL \U3|Mux4~0_combout\ : std_logic;
SIGNAL \U3|Mux3~0_combout\ : std_logic;
SIGNAL \U3|Mux2~0_combout\ : std_logic;
SIGNAL \U3|Mux1~0_combout\ : std_logic;
SIGNAL \U3|Mux0~0_combout\ : std_logic;
SIGNAL \LessThan0~0_combout\ : std_logic;
SIGNAL \U2|WideOr5~combout\ : std_logic;
SIGNAL \U2|WideOr7~0_combout\ : std_logic;
SIGNAL \U2|WideOr6~0_combout\ : std_logic;
SIGNAL \U5|Mux6~0_combout\ : std_logic;
SIGNAL \U5|Mux5~0_combout\ : std_logic;
SIGNAL \U5|Mux4~0_combout\ : std_logic;
SIGNAL \U5|Mux3~0_combout\ : std_logic;
SIGNAL \U5|Mux2~0_combout\ : std_logic;
SIGNAL \U5|Mux1~0_combout\ : std_logic;
SIGNAL \U5|Mux0~0_combout\ : std_logic;
SIGNAL sig_write_addr : std_logic_vector(0 DOWNTO 0);
SIGNAL sig_data_in : std_logic_vector(3 DOWNTO 0);
SIGNAL \U2|count\ : std_logic_vector(3 DOWNTO 0);
SIGNAL clk_counter : std_logic_vector(25 DOWNTO 0);
SIGNAL \U5|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \U3|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \U2|ALT_INV_ns_lights[0]~0_combout\ : std_logic;
SIGNAL \ALT_INV_Reset~input_o\ : std_logic;
SIGNAL \ALT_INV_KEY[1]~input_o\ : std_logic;
SIGNAL ALT_INV_sig_write_addr : std_logic_vector(0 DOWNTO 0);

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_CLOCK_50 <= CLOCK_50;
ww_Reset <= Reset;
ww_KEY <= KEY;
ww_SW <= SW;
LEDR <= ww_LEDR;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\CLOCK_50~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \CLOCK_50~input_o\);
\U5|ALT_INV_Mux1~0_combout\ <= NOT \U5|Mux1~0_combout\;
\U3|ALT_INV_Mux0~0_combout\ <= NOT \U3|Mux0~0_combout\;
\U2|ALT_INV_ns_lights[0]~0_combout\ <= NOT \U2|ns_lights[0]~0_combout\;
\ALT_INV_Reset~input_o\ <= NOT \Reset~input_o\;
\ALT_INV_KEY[1]~input_o\ <= NOT \KEY[1]~input_o\;
ALT_INV_sig_write_addr(0) <= NOT sig_write_addr(0);
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: IOOBUF_X69_Y73_N16
\LEDR[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|ALT_INV_ns_lights[0]~0_combout\,
	devoe => ww_devoe,
	o => \LEDR[0]~output_o\);

-- Location: IOOBUF_X94_Y73_N2
\LEDR[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|ns_lights[1]~1_combout\,
	devoe => ww_devoe,
	o => \LEDR[1]~output_o\);

-- Location: IOOBUF_X94_Y73_N9
\LEDR[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|ns_lights[2]~2_combout\,
	devoe => ww_devoe,
	o => \LEDR[2]~output_o\);

-- Location: IOOBUF_X107_Y73_N16
\LEDR[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|ew_lights[0]~0_combout\,
	devoe => ww_devoe,
	o => \LEDR[3]~output_o\);

-- Location: IOOBUF_X87_Y73_N16
\LEDR[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|ew_lights[1]~1_combout\,
	devoe => ww_devoe,
	o => \LEDR[4]~output_o\);

-- Location: IOOBUF_X87_Y73_N9
\LEDR[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|ew_lights[2]~2_combout\,
	devoe => ww_devoe,
	o => \LEDR[5]~output_o\);

-- Location: IOOBUF_X72_Y73_N9
\LEDR[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|ped_walk~0_combout\,
	devoe => ww_devoe,
	o => \LEDR[6]~output_o\);

-- Location: IOOBUF_X72_Y73_N2
\LEDR[7]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|ped_req~q\,
	devoe => ww_devoe,
	o => \LEDR[7]~output_o\);

-- Location: IOOBUF_X69_Y73_N2
\LEDR[8]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_KEY[1]~input_o\,
	devoe => ww_devoe,
	o => \LEDR[8]~output_o\);

-- Location: IOOBUF_X69_Y73_N23
\HEX0[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[0]~output_o\);

-- Location: IOOBUF_X107_Y73_N23
\HEX0[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[1]~output_o\);

-- Location: IOOBUF_X67_Y73_N23
\HEX0[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[2]~output_o\);

-- Location: IOOBUF_X115_Y50_N2
\HEX0[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[3]~output_o\);

-- Location: IOOBUF_X115_Y54_N16
\HEX0[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[4]~output_o\);

-- Location: IOOBUF_X115_Y67_N16
\HEX0[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[5]~output_o\);

-- Location: IOOBUF_X115_Y69_N2
\HEX0[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[6]~output_o\);

-- Location: IOOBUF_X115_Y41_N2
\HEX1[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \LessThan0~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[0]~output_o\);

-- Location: IOOBUF_X115_Y30_N9
\HEX1[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX1[1]~output_o\);

-- Location: IOOBUF_X115_Y25_N23
\HEX1[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX1[2]~output_o\);

-- Location: IOOBUF_X115_Y30_N2
\HEX1[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \LessThan0~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[3]~output_o\);

-- Location: IOOBUF_X115_Y20_N9
\HEX1[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \LessThan0~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[4]~output_o\);

-- Location: IOOBUF_X115_Y22_N2
\HEX1[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \LessThan0~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[5]~output_o\);

-- Location: IOOBUF_X115_Y28_N9
\HEX1[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \HEX1[6]~output_o\);

-- Location: IOOBUF_X115_Y17_N9
\HEX2[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[0]~output_o\);

-- Location: IOOBUF_X115_Y16_N2
\HEX2[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[1]~output_o\);

-- Location: IOOBUF_X115_Y19_N9
\HEX2[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[2]~output_o\);

-- Location: IOOBUF_X115_Y19_N2
\HEX2[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[3]~output_o\);

-- Location: IOOBUF_X115_Y18_N2
\HEX2[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[4]~output_o\);

-- Location: IOOBUF_X115_Y20_N2
\HEX2[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|ALT_INV_Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[5]~output_o\);

-- Location: IOOBUF_X115_Y21_N16
\HEX2[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U5|Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[6]~output_o\);

-- Location: IOIBUF_X0_Y36_N15
\CLOCK_50~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLOCK_50,
	o => \CLOCK_50~input_o\);

-- Location: CLKCTRL_G4
\CLOCK_50~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \CLOCK_50~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \CLOCK_50~inputclkctrl_outclk\);

-- Location: IOIBUF_X115_Y40_N8
\KEY[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(0),
	o => \KEY[0]~input_o\);

-- Location: LCCOMB_X112_Y18_N6
\Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = clk_counter(0) $ (VCC)
-- \Add0~1\ = CARRY(clk_counter(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(0),
	datad => VCC,
	combout => \Add0~0_combout\,
	cout => \Add0~1\);

-- Location: IOIBUF_X115_Y14_N8
\Reset~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Reset,
	o => \Reset~input_o\);

-- Location: FF_X112_Y18_N7
\clk_counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(0));

-- Location: IOIBUF_X115_Y10_N1
\SW[6]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(6),
	o => \SW[6]~input_o\);

-- Location: IOIBUF_X115_Y15_N8
\SW[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(2),
	o => \SW[2]~input_o\);

-- Location: LCCOMB_X114_Y23_N6
\sig_data_in~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \sig_data_in~2_combout\ = (clk_counter(0) & (\SW[6]~input_o\)) # (!clk_counter(0) & ((\SW[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(0),
	datac => \SW[6]~input_o\,
	datad => \SW[2]~input_o\,
	combout => \sig_data_in~2_combout\);

-- Location: FF_X114_Y23_N7
\sig_data_in[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \sig_data_in~2_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sig_data_in(2));

-- Location: LCCOMB_X113_Y23_N12
\U1|tmp_ram~12feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|tmp_ram~12feeder_combout\ = sig_data_in(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => sig_data_in(2),
	combout => \U1|tmp_ram~12feeder_combout\);

-- Location: LCCOMB_X114_Y23_N10
\sig_write_addr[0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \sig_write_addr[0]~feeder_combout\ = clk_counter(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clk_counter(0),
	combout => \sig_write_addr[0]~feeder_combout\);

-- Location: FF_X114_Y23_N11
\sig_write_addr[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \sig_write_addr[0]~feeder_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sig_write_addr(0));

-- Location: FF_X113_Y23_N13
\U1|tmp_ram~12\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|tmp_ram~12feeder_combout\,
	ena => sig_write_addr(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|tmp_ram~12_q\);

-- Location: LCCOMB_X113_Y26_N4
\U2|current_state.st_ns_yellow~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|current_state.st_ns_yellow~0_combout\ = !\U2|current_state.st_ns_green~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U2|current_state.st_ns_green~q\,
	combout => \U2|current_state.st_ns_yellow~0_combout\);

-- Location: FF_X113_Y26_N9
\U2|current_state.st_ns_yellow\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U2|current_state.st_ns_yellow~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	ena => \U2|current_state~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|current_state.st_ns_yellow~q\);

-- Location: FF_X113_Y26_N19
\U2|current_state.st_all_red_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U2|current_state.st_ns_yellow~q\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	ena => \U2|current_state~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|current_state.st_all_red_1~q\);

-- Location: LCCOMB_X112_Y26_N28
\U2|next_state.st_ew_green~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|next_state.st_ew_green~0_combout\ = (!\U2|ped_req~q\ & \U2|current_state.st_all_red_1~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U2|ped_req~q\,
	datad => \U2|current_state.st_all_red_1~q\,
	combout => \U2|next_state.st_ew_green~0_combout\);

-- Location: FF_X113_Y26_N5
\U2|current_state.st_ew_green\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U2|next_state.st_ew_green~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	ena => \U2|current_state~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|current_state.st_ew_green~q\);

-- Location: LCCOMB_X113_Y26_N26
\U2|WideOr8~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|WideOr8~0_combout\ = (!\U2|current_state.st_ns_yellow~q\ & (!\U2|current_state.st_ew_green~q\ & !\U2|current_state.st_all_red_1~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|current_state.st_ns_yellow~q\,
	datab => \U2|current_state.st_ew_green~q\,
	datad => \U2|current_state.st_all_red_1~q\,
	combout => \U2|WideOr8~0_combout\);

-- Location: LCCOMB_X114_Y23_N4
\U1|tmp_ram~8feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|tmp_ram~8feeder_combout\ = sig_data_in(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => sig_data_in(2),
	combout => \U1|tmp_ram~8feeder_combout\);

-- Location: FF_X114_Y23_N5
\U1|tmp_ram~8\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|tmp_ram~8feeder_combout\,
	ena => ALT_INV_sig_write_addr(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|tmp_ram~8_q\);

-- Location: LCCOMB_X113_Y23_N24
\U1|tmp_ram~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|tmp_ram~16_combout\ = (\U2|WideOr8~0_combout\ & ((\U1|tmp_ram~8_q\))) # (!\U2|WideOr8~0_combout\ & (\U1|tmp_ram~12_q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|tmp_ram~12_q\,
	datac => \U2|WideOr8~0_combout\,
	datad => \U1|tmp_ram~8_q\,
	combout => \U1|tmp_ram~16_combout\);

-- Location: FF_X113_Y23_N25
\U1|Data_out[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|tmp_ram~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|Data_out[2]~reg0_q\);

-- Location: FF_X113_Y26_N11
\U2|current_state.st_ew_yellow\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U2|current_state.st_ew_green~q\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	ena => \U2|current_state~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|current_state.st_ew_yellow~q\);

-- Location: FF_X113_Y26_N31
\U2|current_state.st_all_red_2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U2|current_state.st_ew_yellow~q\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	ena => \U2|current_state~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|current_state.st_all_red_2~q\);

-- Location: LCCOMB_X112_Y26_N14
\U2|next_state.st_ped_walk~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|next_state.st_ped_walk~0_combout\ = (\U2|ped_req~q\ & ((\U2|current_state.st_all_red_2~q\) # (\U2|current_state.st_all_red_1~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U2|ped_req~q\,
	datac => \U2|current_state.st_all_red_2~q\,
	datad => \U2|current_state.st_all_red_1~q\,
	combout => \U2|next_state.st_ped_walk~0_combout\);

-- Location: FF_X113_Y26_N1
\U2|current_state.st_ped_walk\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U2|next_state.st_ped_walk~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	ena => \U2|current_state~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|current_state.st_ped_walk~q\);

-- Location: LCCOMB_X113_Y26_N10
\U2|count~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~16_combout\ = (\U2|current_state.st_ped_walk~q\) # ((\U1|Data_out[2]~reg0_q\ & ((\U2|current_state.st_ew_green~q\) # (!\U2|current_state.st_ns_green~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|current_state.st_ns_green~q\,
	datab => \U1|Data_out[2]~reg0_q\,
	datac => \U2|current_state.st_ew_green~q\,
	datad => \U2|current_state.st_ped_walk~q\,
	combout => \U2|count~16_combout\);

-- Location: IOIBUF_X115_Y13_N8
\SW[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(3),
	o => \SW[3]~input_o\);

-- Location: IOIBUF_X115_Y15_N1
\SW[7]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(7),
	o => \SW[7]~input_o\);

-- Location: LCCOMB_X114_Y23_N28
\sig_data_in~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \sig_data_in~1_combout\ = (clk_counter(0) & ((\SW[7]~input_o\))) # (!clk_counter(0) & (\SW[3]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(0),
	datac => \SW[3]~input_o\,
	datad => \SW[7]~input_o\,
	combout => \sig_data_in~1_combout\);

-- Location: FF_X114_Y23_N29
\sig_data_in[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \sig_data_in~1_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sig_data_in(3));

-- Location: LCCOMB_X113_Y23_N22
\U1|tmp_ram~13feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|tmp_ram~13feeder_combout\ = sig_data_in(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => sig_data_in(3),
	combout => \U1|tmp_ram~13feeder_combout\);

-- Location: FF_X113_Y23_N23
\U1|tmp_ram~13\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|tmp_ram~13feeder_combout\,
	ena => sig_write_addr(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|tmp_ram~13_q\);

-- Location: LCCOMB_X114_Y23_N22
\U1|tmp_ram~9feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|tmp_ram~9feeder_combout\ = sig_data_in(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => sig_data_in(3),
	combout => \U1|tmp_ram~9feeder_combout\);

-- Location: FF_X114_Y23_N23
\U1|tmp_ram~9\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|tmp_ram~9feeder_combout\,
	ena => ALT_INV_sig_write_addr(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|tmp_ram~9_q\);

-- Location: LCCOMB_X113_Y23_N10
\U1|tmp_ram~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|tmp_ram~15_combout\ = (\U2|WideOr8~0_combout\ & ((\U1|tmp_ram~9_q\))) # (!\U2|WideOr8~0_combout\ & (\U1|tmp_ram~13_q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|WideOr8~0_combout\,
	datac => \U1|tmp_ram~13_q\,
	datad => \U1|tmp_ram~9_q\,
	combout => \U1|tmp_ram~15_combout\);

-- Location: FF_X113_Y23_N11
\U1|Data_out[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|tmp_ram~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|Data_out[3]~reg0_q\);

-- Location: IOIBUF_X115_Y17_N1
\SW[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(0),
	o => \SW[0]~input_o\);

-- Location: IOIBUF_X115_Y18_N8
\SW[4]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(4),
	o => \SW[4]~input_o\);

-- Location: LCCOMB_X114_Y23_N12
\sig_data_in~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \sig_data_in~0_combout\ = (clk_counter(0) & ((\SW[4]~input_o\))) # (!clk_counter(0) & (\SW[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(0),
	datac => \SW[0]~input_o\,
	datad => \SW[4]~input_o\,
	combout => \sig_data_in~0_combout\);

-- Location: FF_X114_Y23_N13
\sig_data_in[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \sig_data_in~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sig_data_in(0));

-- Location: LCCOMB_X114_Y23_N20
\U1|tmp_ram~6feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|tmp_ram~6feeder_combout\ = sig_data_in(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => sig_data_in(0),
	combout => \U1|tmp_ram~6feeder_combout\);

-- Location: FF_X114_Y23_N21
\U1|tmp_ram~6\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|tmp_ram~6feeder_combout\,
	ena => ALT_INV_sig_write_addr(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|tmp_ram~6_q\);

-- Location: LCCOMB_X113_Y23_N4
\U1|tmp_ram~10feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|tmp_ram~10feeder_combout\ = sig_data_in(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => sig_data_in(0),
	combout => \U1|tmp_ram~10feeder_combout\);

-- Location: FF_X113_Y23_N5
\U1|tmp_ram~10\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|tmp_ram~10feeder_combout\,
	ena => sig_write_addr(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|tmp_ram~10_q\);

-- Location: LCCOMB_X113_Y23_N16
\U1|tmp_ram~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|tmp_ram~14_combout\ = (\U2|WideOr8~0_combout\ & (\U1|tmp_ram~6_q\)) # (!\U2|WideOr8~0_combout\ & ((\U1|tmp_ram~10_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|tmp_ram~6_q\,
	datab => \U1|tmp_ram~10_q\,
	datac => \U2|WideOr8~0_combout\,
	combout => \U1|tmp_ram~14_combout\);

-- Location: FF_X113_Y23_N17
\U1|Data_out[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|tmp_ram~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|Data_out[0]~reg0_q\);

-- Location: IOIBUF_X115_Y11_N8
\SW[5]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(5),
	o => \SW[5]~input_o\);

-- Location: IOIBUF_X115_Y14_N1
\SW[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(1),
	o => \SW[1]~input_o\);

-- Location: LCCOMB_X114_Y23_N24
\sig_data_in~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \sig_data_in~3_combout\ = (clk_counter(0) & (\SW[5]~input_o\)) # (!clk_counter(0) & ((\SW[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(0),
	datac => \SW[5]~input_o\,
	datad => \SW[1]~input_o\,
	combout => \sig_data_in~3_combout\);

-- Location: FF_X114_Y23_N25
\sig_data_in[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \sig_data_in~3_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sig_data_in(1));

-- Location: LCCOMB_X113_Y23_N26
\U1|tmp_ram~11feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|tmp_ram~11feeder_combout\ = sig_data_in(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => sig_data_in(1),
	combout => \U1|tmp_ram~11feeder_combout\);

-- Location: FF_X113_Y23_N27
\U1|tmp_ram~11\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|tmp_ram~11feeder_combout\,
	ena => sig_write_addr(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|tmp_ram~11_q\);

-- Location: LCCOMB_X114_Y23_N18
\U1|tmp_ram~7feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|tmp_ram~7feeder_combout\ = sig_data_in(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => sig_data_in(1),
	combout => \U1|tmp_ram~7feeder_combout\);

-- Location: FF_X114_Y23_N19
\U1|tmp_ram~7\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|tmp_ram~7feeder_combout\,
	ena => ALT_INV_sig_write_addr(0),
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|tmp_ram~7_q\);

-- Location: LCCOMB_X113_Y23_N18
\U1|tmp_ram~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|tmp_ram~17_combout\ = (\U2|WideOr8~0_combout\ & ((\U1|tmp_ram~7_q\))) # (!\U2|WideOr8~0_combout\ & (\U1|tmp_ram~11_q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|WideOr8~0_combout\,
	datac => \U1|tmp_ram~11_q\,
	datad => \U1|tmp_ram~7_q\,
	combout => \U1|tmp_ram~17_combout\);

-- Location: FF_X113_Y23_N19
\U1|Data_out[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|tmp_ram~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|Data_out[1]~reg0_q\);

-- Location: LCCOMB_X113_Y23_N28
\U2|count~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~5_combout\ = (\U1|Data_out[0]~reg0_q\) # ((!\U1|Data_out[3]~reg0_q\ & (!\U1|Data_out[2]~reg0_q\ & !\U1|Data_out[1]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|Data_out[3]~reg0_q\,
	datab => \U1|Data_out[0]~reg0_q\,
	datac => \U1|Data_out[2]~reg0_q\,
	datad => \U1|Data_out[1]~reg0_q\,
	combout => \U2|count~5_combout\);

-- Location: LCCOMB_X113_Y23_N2
\U2|count[3]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count[3]~11_combout\ = (\U1|Data_out[3]~reg0_q\) # ((\U1|Data_out[0]~reg0_q\) # ((\U1|Data_out[2]~reg0_q\) # (\U1|Data_out[1]~reg0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|Data_out[3]~reg0_q\,
	datab => \U1|Data_out[0]~reg0_q\,
	datac => \U1|Data_out[2]~reg0_q\,
	datad => \U1|Data_out[1]~reg0_q\,
	combout => \U2|count[3]~11_combout\);

-- Location: LCCOMB_X113_Y26_N20
\U2|count~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~4_combout\ = (\U2|current_state.st_ew_green~q\) # (!\U2|current_state.st_ns_green~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U2|current_state.st_ns_green~q\,
	datad => \U2|current_state.st_ew_green~q\,
	combout => \U2|count~4_combout\);

-- Location: LCCOMB_X113_Y26_N24
\U2|count[3]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count[3]~10_combout\ = (\U2|Equal0~0_combout\ & (((\U2|next_state.st_ew_green~0_combout\)) # (!\U2|Selector4~0_combout\))) # (!\U2|Equal0~0_combout\ & (((\U2|count~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|Selector4~0_combout\,
	datab => \U2|count~4_combout\,
	datac => \U2|next_state.st_ew_green~0_combout\,
	datad => \U2|Equal0~0_combout\,
	combout => \U2|count[3]~10_combout\);

-- Location: LCCOMB_X114_Y26_N10
\U2|count~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~12_combout\ = (\U2|count[3]~10_combout\ & ((!\U1|Data_out[1]~reg0_q\) # (!\U2|count[3]~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count[3]~11_combout\,
	datac => \U1|Data_out[1]~reg0_q\,
	datad => \U2|count[3]~10_combout\,
	combout => \U2|count~12_combout\);

-- Location: LCCOMB_X114_Y26_N20
\U2|count~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~13_combout\ = (\U2|Equal0~1_combout\ & (((!\U2|count~12_combout\)))) # (!\U2|Equal0~1_combout\ & (\U2|count\(0) $ ((!\U2|count\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000111101101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(0),
	datab => \U2|Equal0~1_combout\,
	datac => \U2|count\(1),
	datad => \U2|count~12_combout\,
	combout => \U2|count~13_combout\);

-- Location: LCCOMB_X112_Y18_N8
\Add0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~2_combout\ = (clk_counter(1) & (!\Add0~1\)) # (!clk_counter(1) & ((\Add0~1\) # (GND)))
-- \Add0~3\ = CARRY((!\Add0~1\) # (!clk_counter(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_counter(1),
	datad => VCC,
	cin => \Add0~1\,
	combout => \Add0~2_combout\,
	cout => \Add0~3\);

-- Location: FF_X112_Y18_N9
\clk_counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~2_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(1));

-- Location: LCCOMB_X112_Y18_N10
\Add0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~4_combout\ = (clk_counter(2) & (\Add0~3\ $ (GND))) # (!clk_counter(2) & (!\Add0~3\ & VCC))
-- \Add0~5\ = CARRY((clk_counter(2) & !\Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(2),
	datad => VCC,
	cin => \Add0~3\,
	combout => \Add0~4_combout\,
	cout => \Add0~5\);

-- Location: FF_X112_Y18_N11
\clk_counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~4_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(2));

-- Location: LCCOMB_X112_Y18_N12
\Add0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~6_combout\ = (clk_counter(3) & (!\Add0~5\)) # (!clk_counter(3) & ((\Add0~5\) # (GND)))
-- \Add0~7\ = CARRY((!\Add0~5\) # (!clk_counter(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(3),
	datad => VCC,
	cin => \Add0~5\,
	combout => \Add0~6_combout\,
	cout => \Add0~7\);

-- Location: FF_X112_Y18_N13
\clk_counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~6_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(3));

-- Location: LCCOMB_X112_Y18_N14
\Add0~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~8_combout\ = (clk_counter(4) & (\Add0~7\ $ (GND))) # (!clk_counter(4) & (!\Add0~7\ & VCC))
-- \Add0~9\ = CARRY((clk_counter(4) & !\Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_counter(4),
	datad => VCC,
	cin => \Add0~7\,
	combout => \Add0~8_combout\,
	cout => \Add0~9\);

-- Location: FF_X112_Y18_N15
\clk_counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~8_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(4));

-- Location: LCCOMB_X112_Y18_N16
\Add0~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~10_combout\ = (clk_counter(5) & (!\Add0~9\)) # (!clk_counter(5) & ((\Add0~9\) # (GND)))
-- \Add0~11\ = CARRY((!\Add0~9\) # (!clk_counter(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_counter(5),
	datad => VCC,
	cin => \Add0~9\,
	combout => \Add0~10_combout\,
	cout => \Add0~11\);

-- Location: FF_X112_Y18_N17
\clk_counter[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~10_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(5));

-- Location: LCCOMB_X112_Y18_N18
\Add0~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~12_combout\ = (clk_counter(6) & (\Add0~11\ $ (GND))) # (!clk_counter(6) & (!\Add0~11\ & VCC))
-- \Add0~13\ = CARRY((clk_counter(6) & !\Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_counter(6),
	datad => VCC,
	cin => \Add0~11\,
	combout => \Add0~12_combout\,
	cout => \Add0~13\);

-- Location: FF_X112_Y18_N19
\clk_counter[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~12_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(6));

-- Location: LCCOMB_X112_Y18_N20
\Add0~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~14_combout\ = (clk_counter(7) & (!\Add0~13\)) # (!clk_counter(7) & ((\Add0~13\) # (GND)))
-- \Add0~15\ = CARRY((!\Add0~13\) # (!clk_counter(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_counter(7),
	datad => VCC,
	cin => \Add0~13\,
	combout => \Add0~14_combout\,
	cout => \Add0~15\);

-- Location: LCCOMB_X112_Y18_N2
\clk_counter~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_counter~11_combout\ = (\Add0~14_combout\ & !\Equal0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Add0~14_combout\,
	datad => \Equal0~8_combout\,
	combout => \clk_counter~11_combout\);

-- Location: FF_X112_Y18_N3
\clk_counter[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clk_counter~11_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(7));

-- Location: LCCOMB_X112_Y18_N22
\Add0~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~16_combout\ = (clk_counter(8) & (\Add0~15\ $ (GND))) # (!clk_counter(8) & (!\Add0~15\ & VCC))
-- \Add0~17\ = CARRY((clk_counter(8) & !\Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(8),
	datad => VCC,
	cin => \Add0~15\,
	combout => \Add0~16_combout\,
	cout => \Add0~17\);

-- Location: FF_X112_Y18_N23
\clk_counter[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~16_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(8));

-- Location: LCCOMB_X112_Y18_N24
\Add0~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~18_combout\ = (clk_counter(9) & (!\Add0~17\)) # (!clk_counter(9) & ((\Add0~17\) # (GND)))
-- \Add0~19\ = CARRY((!\Add0~17\) # (!clk_counter(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_counter(9),
	datad => VCC,
	cin => \Add0~17\,
	combout => \Add0~18_combout\,
	cout => \Add0~19\);

-- Location: FF_X112_Y18_N25
\clk_counter[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~18_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(9));

-- Location: LCCOMB_X113_Y18_N12
\Equal0~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~5_combout\ = (!clk_counter(7) & (!clk_counter(8) & (clk_counter(6) & !clk_counter(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(7),
	datab => clk_counter(8),
	datac => clk_counter(6),
	datad => clk_counter(9),
	combout => \Equal0~5_combout\);

-- Location: LCCOMB_X112_Y18_N4
\Equal0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~6_combout\ = (clk_counter(4) & (clk_counter(5) & (clk_counter(2) & clk_counter(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(4),
	datab => clk_counter(5),
	datac => clk_counter(2),
	datad => clk_counter(3),
	combout => \Equal0~6_combout\);

-- Location: LCCOMB_X113_Y18_N14
\Equal0~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~7_combout\ = (clk_counter(0) & clk_counter(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clk_counter(0),
	datad => clk_counter(1),
	combout => \Equal0~7_combout\);

-- Location: LCCOMB_X112_Y18_N26
\Add0~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~20_combout\ = (clk_counter(10) & (\Add0~19\ $ (GND))) # (!clk_counter(10) & (!\Add0~19\ & VCC))
-- \Add0~21\ = CARRY((clk_counter(10) & !\Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(10),
	datad => VCC,
	cin => \Add0~19\,
	combout => \Add0~20_combout\,
	cout => \Add0~21\);

-- Location: FF_X112_Y18_N27
\clk_counter[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~20_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(10));

-- Location: LCCOMB_X112_Y18_N28
\Add0~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~22_combout\ = (clk_counter(11) & (!\Add0~21\)) # (!clk_counter(11) & ((\Add0~21\) # (GND)))
-- \Add0~23\ = CARRY((!\Add0~21\) # (!clk_counter(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_counter(11),
	datad => VCC,
	cin => \Add0~21\,
	combout => \Add0~22_combout\,
	cout => \Add0~23\);

-- Location: FF_X112_Y18_N29
\clk_counter[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~22_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(11));

-- Location: LCCOMB_X112_Y18_N30
\Add0~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~24_combout\ = (clk_counter(12) & (\Add0~23\ $ (GND))) # (!clk_counter(12) & (!\Add0~23\ & VCC))
-- \Add0~25\ = CARRY((clk_counter(12) & !\Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_counter(12),
	datad => VCC,
	cin => \Add0~23\,
	combout => \Add0~24_combout\,
	cout => \Add0~25\);

-- Location: LCCOMB_X112_Y18_N0
\clk_counter~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_counter~10_combout\ = (\Add0~24_combout\ & !\Equal0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add0~24_combout\,
	datad => \Equal0~8_combout\,
	combout => \clk_counter~10_combout\);

-- Location: FF_X112_Y18_N1
\clk_counter[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clk_counter~10_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(12));

-- Location: LCCOMB_X112_Y17_N0
\Add0~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~26_combout\ = (clk_counter(13) & (!\Add0~25\)) # (!clk_counter(13) & ((\Add0~25\) # (GND)))
-- \Add0~27\ = CARRY((!\Add0~25\) # (!clk_counter(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(13),
	datad => VCC,
	cin => \Add0~25\,
	combout => \Add0~26_combout\,
	cout => \Add0~27\);

-- Location: LCCOMB_X113_Y17_N20
\clk_counter~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_counter~9_combout\ = (\Add0~26_combout\ & !\Equal0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add0~26_combout\,
	datad => \Equal0~8_combout\,
	combout => \clk_counter~9_combout\);

-- Location: FF_X113_Y17_N21
\clk_counter[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clk_counter~9_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(13));

-- Location: LCCOMB_X112_Y17_N2
\Add0~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~28_combout\ = (clk_counter(14) & (\Add0~27\ $ (GND))) # (!clk_counter(14) & (!\Add0~27\ & VCC))
-- \Add0~29\ = CARRY((clk_counter(14) & !\Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_counter(14),
	datad => VCC,
	cin => \Add0~27\,
	combout => \Add0~28_combout\,
	cout => \Add0~29\);

-- Location: LCCOMB_X113_Y17_N12
\clk_counter~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_counter~8_combout\ = (!\Equal0~8_combout\ & \Add0~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~8_combout\,
	datad => \Add0~28_combout\,
	combout => \clk_counter~8_combout\);

-- Location: FF_X113_Y17_N13
\clk_counter[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clk_counter~8_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(14));

-- Location: LCCOMB_X112_Y17_N4
\Add0~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~30_combout\ = (clk_counter(15) & (!\Add0~29\)) # (!clk_counter(15) & ((\Add0~29\) # (GND)))
-- \Add0~31\ = CARRY((!\Add0~29\) # (!clk_counter(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(15),
	datad => VCC,
	cin => \Add0~29\,
	combout => \Add0~30_combout\,
	cout => \Add0~31\);

-- Location: LCCOMB_X113_Y17_N2
\clk_counter~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_counter~7_combout\ = (\Add0~30_combout\ & !\Equal0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add0~30_combout\,
	datad => \Equal0~8_combout\,
	combout => \clk_counter~7_combout\);

-- Location: FF_X113_Y17_N3
\clk_counter[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clk_counter~7_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(15));

-- Location: LCCOMB_X112_Y17_N6
\Add0~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~32_combout\ = (clk_counter(16) & (\Add0~31\ $ (GND))) # (!clk_counter(16) & (!\Add0~31\ & VCC))
-- \Add0~33\ = CARRY((clk_counter(16) & !\Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(16),
	datad => VCC,
	cin => \Add0~31\,
	combout => \Add0~32_combout\,
	cout => \Add0~33\);

-- Location: FF_X112_Y17_N7
\clk_counter[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~32_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(16));

-- Location: LCCOMB_X112_Y17_N8
\Add0~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~34_combout\ = (clk_counter(17) & (!\Add0~33\)) # (!clk_counter(17) & ((\Add0~33\) # (GND)))
-- \Add0~35\ = CARRY((!\Add0~33\) # (!clk_counter(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(17),
	datad => VCC,
	cin => \Add0~33\,
	combout => \Add0~34_combout\,
	cout => \Add0~35\);

-- Location: LCCOMB_X113_Y17_N4
\clk_counter~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_counter~6_combout\ = (!\Equal0~8_combout\ & \Add0~34_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~8_combout\,
	datad => \Add0~34_combout\,
	combout => \clk_counter~6_combout\);

-- Location: FF_X113_Y17_N5
\clk_counter[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clk_counter~6_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(17));

-- Location: LCCOMB_X112_Y17_N10
\Add0~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~36_combout\ = (clk_counter(18) & (\Add0~35\ $ (GND))) # (!clk_counter(18) & (!\Add0~35\ & VCC))
-- \Add0~37\ = CARRY((clk_counter(18) & !\Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(18),
	datad => VCC,
	cin => \Add0~35\,
	combout => \Add0~36_combout\,
	cout => \Add0~37\);

-- Location: FF_X112_Y17_N11
\clk_counter[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~36_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(18));

-- Location: LCCOMB_X112_Y17_N12
\Add0~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~38_combout\ = (clk_counter(19) & (!\Add0~37\)) # (!clk_counter(19) & ((\Add0~37\) # (GND)))
-- \Add0~39\ = CARRY((!\Add0~37\) # (!clk_counter(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_counter(19),
	datad => VCC,
	cin => \Add0~37\,
	combout => \Add0~38_combout\,
	cout => \Add0~39\);

-- Location: LCCOMB_X113_Y17_N8
\clk_counter~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_counter~5_combout\ = (!\Equal0~8_combout\ & \Add0~38_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~8_combout\,
	datad => \Add0~38_combout\,
	combout => \clk_counter~5_combout\);

-- Location: FF_X113_Y17_N9
\clk_counter[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clk_counter~5_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(19));

-- Location: LCCOMB_X112_Y17_N14
\Add0~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~40_combout\ = (clk_counter(20) & (\Add0~39\ $ (GND))) # (!clk_counter(20) & (!\Add0~39\ & VCC))
-- \Add0~41\ = CARRY((clk_counter(20) & !\Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(20),
	datad => VCC,
	cin => \Add0~39\,
	combout => \Add0~40_combout\,
	cout => \Add0~41\);

-- Location: LCCOMB_X112_Y17_N30
\clk_counter~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_counter~4_combout\ = (\Add0~40_combout\ & !\Equal0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Add0~40_combout\,
	datad => \Equal0~8_combout\,
	combout => \clk_counter~4_combout\);

-- Location: FF_X112_Y17_N31
\clk_counter[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clk_counter~4_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(20));

-- Location: LCCOMB_X112_Y17_N16
\Add0~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~42_combout\ = (clk_counter(21) & (!\Add0~41\)) # (!clk_counter(21) & ((\Add0~41\) # (GND)))
-- \Add0~43\ = CARRY((!\Add0~41\) # (!clk_counter(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_counter(21),
	datad => VCC,
	cin => \Add0~41\,
	combout => \Add0~42_combout\,
	cout => \Add0~43\);

-- Location: LCCOMB_X112_Y17_N28
\clk_counter~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_counter~3_combout\ = (!\Equal0~8_combout\ & \Add0~42_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~8_combout\,
	datad => \Add0~42_combout\,
	combout => \clk_counter~3_combout\);

-- Location: FF_X112_Y17_N29
\clk_counter[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clk_counter~3_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(21));

-- Location: LCCOMB_X112_Y17_N18
\Add0~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~44_combout\ = (clk_counter(22) & (\Add0~43\ $ (GND))) # (!clk_counter(22) & (!\Add0~43\ & VCC))
-- \Add0~45\ = CARRY((clk_counter(22) & !\Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(22),
	datad => VCC,
	cin => \Add0~43\,
	combout => \Add0~44_combout\,
	cout => \Add0~45\);

-- Location: LCCOMB_X112_Y17_N26
\clk_counter~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_counter~2_combout\ = (!\Equal0~8_combout\ & \Add0~44_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~8_combout\,
	datad => \Add0~44_combout\,
	combout => \clk_counter~2_combout\);

-- Location: FF_X112_Y17_N27
\clk_counter[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clk_counter~2_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(22));

-- Location: LCCOMB_X112_Y17_N20
\Add0~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~46_combout\ = (clk_counter(23) & (!\Add0~45\)) # (!clk_counter(23) & ((\Add0~45\) # (GND)))
-- \Add0~47\ = CARRY((!\Add0~45\) # (!clk_counter(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => clk_counter(23),
	datad => VCC,
	cin => \Add0~45\,
	combout => \Add0~46_combout\,
	cout => \Add0~47\);

-- Location: LCCOMB_X113_Y17_N28
\clk_counter~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_counter~1_combout\ = (!\Equal0~8_combout\ & \Add0~46_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~8_combout\,
	datad => \Add0~46_combout\,
	combout => \clk_counter~1_combout\);

-- Location: FF_X113_Y17_N29
\clk_counter[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clk_counter~1_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(23));

-- Location: LCCOMB_X112_Y17_N22
\Add0~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~48_combout\ = (clk_counter(24) & (\Add0~47\ $ (GND))) # (!clk_counter(24) & (!\Add0~47\ & VCC))
-- \Add0~49\ = CARRY((clk_counter(24) & !\Add0~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(24),
	datad => VCC,
	cin => \Add0~47\,
	combout => \Add0~48_combout\,
	cout => \Add0~49\);

-- Location: FF_X112_Y17_N23
\clk_counter[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \Add0~48_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(24));

-- Location: LCCOMB_X112_Y17_N24
\Add0~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~50_combout\ = \Add0~49\ $ (clk_counter(25))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => clk_counter(25),
	cin => \Add0~49\,
	combout => \Add0~50_combout\);

-- Location: LCCOMB_X113_Y17_N6
\clk_counter~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \clk_counter~0_combout\ = (!\Equal0~8_combout\ & \Add0~50_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal0~8_combout\,
	datad => \Add0~50_combout\,
	combout => \clk_counter~0_combout\);

-- Location: FF_X113_Y17_N7
\clk_counter[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \clk_counter~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clk_counter(25));

-- Location: LCCOMB_X113_Y17_N26
\Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = (clk_counter(25) & (!clk_counter(24) & (clk_counter(22) & clk_counter(23))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(25),
	datab => clk_counter(24),
	datac => clk_counter(22),
	datad => clk_counter(23),
	combout => \Equal0~0_combout\);

-- Location: LCCOMB_X113_Y17_N14
\Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = (!clk_counter(18) & (clk_counter(21) & (clk_counter(19) & clk_counter(20))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(18),
	datab => clk_counter(21),
	datac => clk_counter(19),
	datad => clk_counter(20),
	combout => \Equal0~1_combout\);

-- Location: LCCOMB_X113_Y17_N22
\Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~2_combout\ = (clk_counter(14) & (!clk_counter(16) & (clk_counter(17) & clk_counter(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(14),
	datab => clk_counter(16),
	datac => clk_counter(17),
	datad => clk_counter(15),
	combout => \Equal0~2_combout\);

-- Location: LCCOMB_X113_Y17_N10
\Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~3_combout\ = (!clk_counter(10) & (clk_counter(13) & (!clk_counter(11) & clk_counter(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clk_counter(10),
	datab => clk_counter(13),
	datac => clk_counter(11),
	datad => clk_counter(12),
	combout => \Equal0~3_combout\);

-- Location: LCCOMB_X113_Y17_N16
\Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~4_combout\ = (\Equal0~0_combout\ & (\Equal0~1_combout\ & (\Equal0~2_combout\ & \Equal0~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \Equal0~1_combout\,
	datac => \Equal0~2_combout\,
	datad => \Equal0~3_combout\,
	combout => \Equal0~4_combout\);

-- Location: LCCOMB_X113_Y17_N18
\Equal0~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~8_combout\ = (\Equal0~5_combout\ & (\Equal0~6_combout\ & (\Equal0~7_combout\ & \Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~5_combout\,
	datab => \Equal0~6_combout\,
	datac => \Equal0~7_combout\,
	datad => \Equal0~4_combout\,
	combout => \Equal0~8_combout\);

-- Location: LCCOMB_X113_Y17_N24
\sig_tick~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \sig_tick~feeder_combout\ = \Equal0~8_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \Equal0~8_combout\,
	combout => \sig_tick~feeder_combout\);

-- Location: FF_X113_Y17_N25
sig_tick : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \sig_tick~feeder_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sig_tick~q\);

-- Location: FF_X114_Y26_N21
\U2|count[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|count~13_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \sig_tick~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|count\(1));

-- Location: LCCOMB_X114_Y26_N16
\U2|count~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~21_combout\ = (!\U2|count\(2) & (!\U2|count\(1) & (\U1|Data_out[3]~reg0_q\ & !\U2|count\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(1),
	datac => \U1|Data_out[3]~reg0_q\,
	datad => \U2|count\(3),
	combout => \U2|count~21_combout\);

-- Location: LCCOMB_X114_Y26_N30
\U2|count~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~19_combout\ = (\U2|count\(3) & ((\U2|count\(2)) # ((\U2|count\(1)) # (\U2|count\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(1),
	datac => \U2|count\(3),
	datad => \U2|count\(0),
	combout => \U2|count~19_combout\);

-- Location: LCCOMB_X114_Y26_N6
\U2|count~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~20_combout\ = (\U2|count~19_combout\) # ((\U2|count[3]~11_combout\ & (\U2|count~21_combout\ & \U2|count[3]~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count[3]~11_combout\,
	datab => \U2|count~21_combout\,
	datac => \U2|count~19_combout\,
	datad => \U2|count[3]~10_combout\,
	combout => \U2|count~20_combout\);

-- Location: FF_X114_Y26_N7
\U2|count[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|count~20_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \sig_tick~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|count\(3));

-- Location: LCCOMB_X114_Y26_N24
\U2|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|Equal0~1_combout\ = (!\U2|count\(2) & (!\U2|count\(1) & !\U2|count\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(1),
	datad => \U2|count\(3),
	combout => \U2|Equal0~1_combout\);

-- Location: LCCOMB_X113_Y26_N8
\U2|count~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~7_combout\ = (!\U2|count\(0) & ((\U2|current_state.st_ew_yellow~q\) # ((\U2|current_state.st_ns_yellow~q\) # (!\U2|Equal0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|current_state.st_ew_yellow~q\,
	datab => \U2|count\(0),
	datac => \U2|current_state.st_ns_yellow~q\,
	datad => \U2|Equal0~1_combout\,
	combout => \U2|count~7_combout\);

-- Location: LCCOMB_X113_Y26_N22
\U2|count~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~6_combout\ = (\U2|count~4_combout\ & (\U2|Equal0~1_combout\ & ((\U2|count~5_combout\) # (\U2|count\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count~5_combout\,
	datab => \U2|count\(0),
	datac => \U2|count~4_combout\,
	datad => \U2|Equal0~1_combout\,
	combout => \U2|count~6_combout\);

-- Location: LCCOMB_X112_Y26_N8
\U2|count[3]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count[3]~8_combout\ = (\U2|Equal0~0_combout\ & (((\U2|current_state.st_all_red_1~q\ & !\U2|ped_req~q\)) # (!\U2|Selector4~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|Selector4~0_combout\,
	datab => \U2|current_state.st_all_red_1~q\,
	datac => \U2|ped_req~q\,
	datad => \U2|Equal0~0_combout\,
	combout => \U2|count[3]~8_combout\);

-- Location: LCCOMB_X113_Y26_N2
\U2|count~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~9_combout\ = (\U2|count~7_combout\) # ((\U2|count~6_combout\) # ((\U2|count~5_combout\ & \U2|count[3]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count~5_combout\,
	datab => \U2|count~7_combout\,
	datac => \U2|count~6_combout\,
	datad => \U2|count[3]~8_combout\,
	combout => \U2|count~9_combout\);

-- Location: FF_X113_Y26_N3
\U2|count[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|count~9_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \sig_tick~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|count\(0));

-- Location: LCCOMB_X113_Y26_N30
\U2|count~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~17_combout\ = (\U2|count~16_combout\ & (!\U2|count\(0) & \U2|Equal0~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count~16_combout\,
	datab => \U2|count\(0),
	datad => \U2|Equal0~1_combout\,
	combout => \U2|count~17_combout\);

-- Location: LCCOMB_X114_Y26_N12
\U2|count~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~15_combout\ = (\U2|count\(2) & ((\U2|count\(1)) # ((\U2|count\(0))))) # (!\U2|count\(2) & (!\U2|count\(1) & (\U2|count\(3) & !\U2|count\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(1),
	datac => \U2|count\(3),
	datad => \U2|count\(0),
	combout => \U2|count~15_combout\);

-- Location: LCCOMB_X113_Y26_N14
\U2|count~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~14_combout\ = (\U2|next_state.st_ped_walk~0_combout\) # ((\U1|Data_out[2]~reg0_q\ & ((\U2|next_state.st_ew_green~0_combout\) # (!\U2|Selector4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|Selector4~0_combout\,
	datab => \U2|next_state.st_ew_green~0_combout\,
	datac => \U2|next_state.st_ped_walk~0_combout\,
	datad => \U1|Data_out[2]~reg0_q\,
	combout => \U2|count~14_combout\);

-- Location: LCCOMB_X113_Y26_N12
\U2|count~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|count~18_combout\ = (\U2|Equal0~0_combout\ & (((\U2|count~14_combout\)))) # (!\U2|Equal0~0_combout\ & ((\U2|count~17_combout\) # ((\U2|count~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count~17_combout\,
	datab => \U2|count~15_combout\,
	datac => \U2|count~14_combout\,
	datad => \U2|Equal0~0_combout\,
	combout => \U2|count~18_combout\);

-- Location: FF_X113_Y26_N13
\U2|count[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|count~18_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \sig_tick~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|count\(2));

-- Location: LCCOMB_X113_Y26_N6
\U2|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|Equal0~0_combout\ = (!\U2|count\(2) & (\U2|count\(0) & (!\U2|count\(1) & !\U2|count\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(0),
	datac => \U2|count\(1),
	datad => \U2|count\(3),
	combout => \U2|Equal0~0_combout\);

-- Location: LCCOMB_X113_Y26_N0
\U2|current_state~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|current_state~12_combout\ = (\U2|Equal0~0_combout\ & \sig_tick~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|Equal0~0_combout\,
	datad => \sig_tick~q\,
	combout => \U2|current_state~12_combout\);

-- Location: LCCOMB_X112_Y26_N20
\U2|ped_req~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|ped_req~0_combout\ = (\KEY[0]~input_o\ & (\U2|ped_req~q\ & ((!\U2|next_state.st_ped_walk~0_combout\) # (!\U2|current_state~12_combout\)))) # (!\KEY[0]~input_o\ & (((!\U2|next_state.st_ped_walk~0_combout\)) # (!\U2|current_state~12_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY[0]~input_o\,
	datab => \U2|current_state~12_combout\,
	datac => \U2|ped_req~q\,
	datad => \U2|next_state.st_ped_walk~0_combout\,
	combout => \U2|ped_req~0_combout\);

-- Location: FF_X112_Y26_N21
\U2|ped_req\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|ped_req~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|ped_req~q\);

-- Location: FF_X113_Y26_N27
\U2|current_state.st_ped_clear\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U2|current_state.st_ped_walk~q\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	ena => \U2|current_state~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|current_state.st_ped_clear~q\);

-- Location: LCCOMB_X112_Y26_N26
\U2|Selector4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|Selector4~0_combout\ = (!\U2|current_state.st_ped_clear~q\ & ((\U2|ped_req~q\) # (!\U2|current_state.st_all_red_2~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U2|ped_req~q\,
	datac => \U2|current_state.st_all_red_2~q\,
	datad => \U2|current_state.st_ped_clear~q\,
	combout => \U2|Selector4~0_combout\);

-- Location: FF_X113_Y26_N21
\U2|current_state.st_ns_green\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U2|Selector4~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	ena => \U2|current_state~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|current_state.st_ns_green~q\);

-- Location: IOIBUF_X115_Y53_N15
\KEY[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(1),
	o => \KEY[1]~input_o\);

-- Location: LCCOMB_X110_Y26_N24
\U2|ns_lights[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|ns_lights[0]~0_combout\ = (\U2|current_state.st_ns_green~q\) # (!\KEY[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U2|current_state.st_ns_green~q\,
	datad => \KEY[1]~input_o\,
	combout => \U2|ns_lights[0]~0_combout\);

-- Location: LCCOMB_X110_Y26_N22
\U2|ns_lights[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|ns_lights[1]~1_combout\ = (\U2|current_state.st_ns_yellow~q\ & \KEY[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U2|current_state.st_ns_yellow~q\,
	datad => \KEY[1]~input_o\,
	combout => \U2|ns_lights[1]~1_combout\);

-- Location: LCCOMB_X110_Y26_N12
\U2|ns_lights[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|ns_lights[2]~2_combout\ = ((!\U2|current_state.st_ns_yellow~q\ & \U2|current_state.st_ns_green~q\)) # (!\KEY[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010101110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY[1]~input_o\,
	datab => \U2|current_state.st_ns_yellow~q\,
	datac => \U2|current_state.st_ns_green~q\,
	combout => \U2|ns_lights[2]~2_combout\);

-- Location: LCCOMB_X110_Y26_N18
\U2|ew_lights[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|ew_lights[0]~0_combout\ = (\U2|current_state.st_ew_green~q\ & \KEY[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U2|current_state.st_ew_green~q\,
	datad => \KEY[1]~input_o\,
	combout => \U2|ew_lights[0]~0_combout\);

-- Location: LCCOMB_X110_Y26_N4
\U2|ew_lights[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|ew_lights[1]~1_combout\ = (\U2|current_state.st_ew_yellow~q\ & \KEY[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U2|current_state.st_ew_yellow~q\,
	datad => \KEY[1]~input_o\,
	combout => \U2|ew_lights[1]~1_combout\);

-- Location: LCCOMB_X110_Y26_N10
\U2|ew_lights[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|ew_lights[2]~2_combout\ = ((!\U2|current_state.st_ew_green~q\ & !\U2|current_state.st_ew_yellow~q\)) # (!\KEY[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U2|current_state.st_ew_green~q\,
	datac => \U2|current_state.st_ew_yellow~q\,
	datad => \KEY[1]~input_o\,
	combout => \U2|ew_lights[2]~2_combout\);

-- Location: LCCOMB_X110_Y26_N8
\U2|ped_walk~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|ped_walk~0_combout\ = (\U2|current_state.st_ped_walk~q\ & \KEY[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U2|current_state.st_ped_walk~q\,
	datad => \KEY[1]~input_o\,
	combout => \U2|ped_walk~0_combout\);

-- Location: LCCOMB_X114_Y26_N0
\U3|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|Mux6~0_combout\ = (\U2|count\(1) & (((\U2|count\(3))))) # (!\U2|count\(1) & (\U2|count\(2) $ (((\U2|count\(0) & !\U2|count\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(1),
	datac => \U2|count\(0),
	datad => \U2|count\(3),
	combout => \U3|Mux6~0_combout\);

-- Location: LCCOMB_X114_Y26_N18
\U3|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|Mux5~0_combout\ = (\U2|count\(2) & ((\U2|count\(3)) # (\U2|count\(1) $ (\U2|count\(0))))) # (!\U2|count\(2) & (\U2|count\(1) & ((\U2|count\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(1),
	datac => \U2|count\(0),
	datad => \U2|count\(3),
	combout => \U3|Mux5~0_combout\);

-- Location: LCCOMB_X114_Y26_N4
\U3|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|Mux4~0_combout\ = (\U2|count\(2) & (((\U2|count\(3))))) # (!\U2|count\(2) & (\U2|count\(1) & ((\U2|count\(3)) # (!\U2|count\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(1),
	datac => \U2|count\(0),
	datad => \U2|count\(3),
	combout => \U3|Mux4~0_combout\);

-- Location: LCCOMB_X114_Y26_N14
\U3|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|Mux3~0_combout\ = (\U2|count\(1) & ((\U2|count\(3)) # ((\U2|count\(2) & \U2|count\(0))))) # (!\U2|count\(1) & (\U2|count\(2) $ (((\U2|count\(0) & !\U2|count\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111010010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(1),
	datac => \U2|count\(0),
	datad => \U2|count\(3),
	combout => \U3|Mux3~0_combout\);

-- Location: LCCOMB_X114_Y26_N28
\U3|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|Mux2~0_combout\ = (\U2|count\(0)) # ((\U2|count\(1) & ((\U2|count\(3)))) # (!\U2|count\(1) & (\U2|count\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(1),
	datac => \U2|count\(0),
	datad => \U2|count\(3),
	combout => \U3|Mux2~0_combout\);

-- Location: LCCOMB_X114_Y26_N22
\U3|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|Mux1~0_combout\ = (\U2|count\(2) & ((\U2|count\(3)) # ((\U2|count\(1) & \U2|count\(0))))) # (!\U2|count\(2) & ((\U2|count\(1)) # ((\U2|count\(0) & !\U2|count\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(1),
	datac => \U2|count\(0),
	datad => \U2|count\(3),
	combout => \U3|Mux1~0_combout\);

-- Location: LCCOMB_X114_Y26_N8
\U3|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|Mux0~0_combout\ = (\U2|count\(2) & (!\U2|count\(3) & ((!\U2|count\(0)) # (!\U2|count\(1))))) # (!\U2|count\(2) & (\U2|count\(1) $ (((\U2|count\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000101101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(1),
	datac => \U2|count\(0),
	datad => \U2|count\(3),
	combout => \U3|Mux0~0_combout\);

-- Location: LCCOMB_X114_Y26_N2
\LessThan0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan0~0_combout\ = (\U2|count\(3) & ((\U2|count\(2)) # (\U2|count\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|count\(2),
	datab => \U2|count\(1),
	datad => \U2|count\(3),
	combout => \LessThan0~0_combout\);

-- Location: LCCOMB_X113_Y26_N28
\U2|WideOr5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|WideOr5~combout\ = (\U2|current_state.st_ns_yellow~q\) # (((\U2|current_state.st_ew_green~q\) # (\U2|current_state.st_all_red_1~q\)) # (!\U2|current_state.st_ns_green~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|current_state.st_ns_yellow~q\,
	datab => \U2|current_state.st_ns_green~q\,
	datac => \U2|current_state.st_ew_green~q\,
	datad => \U2|current_state.st_all_red_1~q\,
	combout => \U2|WideOr5~combout\);

-- Location: LCCOMB_X113_Y26_N16
\U2|WideOr7~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|WideOr7~0_combout\ = ((\U2|current_state.st_ped_walk~q\) # ((\U2|current_state.st_ew_yellow~q\) # (\U2|current_state.st_all_red_1~q\))) # (!\U2|current_state.st_ns_green~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|current_state.st_ns_green~q\,
	datab => \U2|current_state.st_ped_walk~q\,
	datac => \U2|current_state.st_ew_yellow~q\,
	datad => \U2|current_state.st_all_red_1~q\,
	combout => \U2|WideOr7~0_combout\);

-- Location: LCCOMB_X113_Y26_N18
\U2|WideOr6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|WideOr6~0_combout\ = ((\U2|current_state.st_ew_yellow~q\) # ((\U2|current_state.st_ns_yellow~q\) # (\U2|current_state.st_all_red_2~q\))) # (!\U2|current_state.st_ns_green~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|current_state.st_ns_green~q\,
	datab => \U2|current_state.st_ew_yellow~q\,
	datac => \U2|current_state.st_ns_yellow~q\,
	datad => \U2|current_state.st_all_red_2~q\,
	combout => \U2|WideOr6~0_combout\);

-- Location: LCCOMB_X114_Y19_N20
\U5|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U5|Mux6~0_combout\ = (\U2|WideOr6~0_combout\ & (\U2|WideOr5~combout\ $ (\U2|WideOr7~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|WideOr5~combout\,
	datac => \U2|WideOr7~0_combout\,
	datad => \U2|WideOr6~0_combout\,
	combout => \U5|Mux6~0_combout\);

-- Location: LCCOMB_X114_Y19_N14
\U5|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U5|Mux5~0_combout\ = (!\U2|WideOr5~combout\ & (\U2|WideOr7~0_combout\ $ (\U2|WideOr6~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|WideOr5~combout\,
	datac => \U2|WideOr7~0_combout\,
	datad => \U2|WideOr6~0_combout\,
	combout => \U5|Mux5~0_combout\);

-- Location: LCCOMB_X114_Y19_N4
\U5|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U5|Mux4~0_combout\ = (\U2|WideOr5~combout\ & (\U2|WideOr7~0_combout\ & !\U2|WideOr6~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|WideOr5~combout\,
	datac => \U2|WideOr7~0_combout\,
	datad => \U2|WideOr6~0_combout\,
	combout => \U5|Mux4~0_combout\);

-- Location: LCCOMB_X114_Y19_N26
\U5|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U5|Mux3~0_combout\ = (\U2|WideOr5~combout\ & (!\U2|WideOr7~0_combout\ & \U2|WideOr6~0_combout\)) # (!\U2|WideOr5~combout\ & (\U2|WideOr7~0_combout\ $ (!\U2|WideOr6~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|WideOr5~combout\,
	datac => \U2|WideOr7~0_combout\,
	datad => \U2|WideOr6~0_combout\,
	combout => \U5|Mux3~0_combout\);

-- Location: LCCOMB_X114_Y19_N28
\U5|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U5|Mux2~0_combout\ = ((!\U2|WideOr5~combout\ & \U2|WideOr6~0_combout\)) # (!\U2|WideOr7~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|WideOr5~combout\,
	datac => \U2|WideOr7~0_combout\,
	datad => \U2|WideOr6~0_combout\,
	combout => \U5|Mux2~0_combout\);

-- Location: LCCOMB_X114_Y19_N10
\U5|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U5|Mux1~0_combout\ = (\U2|WideOr5~combout\ & (\U2|WideOr7~0_combout\ & \U2|WideOr6~0_combout\)) # (!\U2|WideOr5~combout\ & ((\U2|WideOr7~0_combout\) # (\U2|WideOr6~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|WideOr5~combout\,
	datac => \U2|WideOr7~0_combout\,
	datad => \U2|WideOr6~0_combout\,
	combout => \U5|Mux1~0_combout\);

-- Location: LCCOMB_X114_Y19_N0
\U5|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U5|Mux0~0_combout\ = (\U2|WideOr5~combout\ & ((\U2|WideOr6~0_combout\))) # (!\U2|WideOr5~combout\ & (!\U2|WideOr7~0_combout\ & !\U2|WideOr6~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|WideOr5~combout\,
	datac => \U2|WideOr7~0_combout\,
	datad => \U2|WideOr6~0_combout\,
	combout => \U5|Mux0~0_combout\);

ww_LEDR(0) <= \LEDR[0]~output_o\;

ww_LEDR(1) <= \LEDR[1]~output_o\;

ww_LEDR(2) <= \LEDR[2]~output_o\;

ww_LEDR(3) <= \LEDR[3]~output_o\;

ww_LEDR(4) <= \LEDR[4]~output_o\;

ww_LEDR(5) <= \LEDR[5]~output_o\;

ww_LEDR(6) <= \LEDR[6]~output_o\;

ww_LEDR(7) <= \LEDR[7]~output_o\;

ww_LEDR(8) <= \LEDR[8]~output_o\;

ww_HEX0(0) <= \HEX0[0]~output_o\;

ww_HEX0(1) <= \HEX0[1]~output_o\;

ww_HEX0(2) <= \HEX0[2]~output_o\;

ww_HEX0(3) <= \HEX0[3]~output_o\;

ww_HEX0(4) <= \HEX0[4]~output_o\;

ww_HEX0(5) <= \HEX0[5]~output_o\;

ww_HEX0(6) <= \HEX0[6]~output_o\;

ww_HEX1(0) <= \HEX1[0]~output_o\;

ww_HEX1(1) <= \HEX1[1]~output_o\;

ww_HEX1(2) <= \HEX1[2]~output_o\;

ww_HEX1(3) <= \HEX1[3]~output_o\;

ww_HEX1(4) <= \HEX1[4]~output_o\;

ww_HEX1(5) <= \HEX1[5]~output_o\;

ww_HEX1(6) <= \HEX1[6]~output_o\;

ww_HEX2(0) <= \HEX2[0]~output_o\;

ww_HEX2(1) <= \HEX2[1]~output_o\;

ww_HEX2(2) <= \HEX2[2]~output_o\;

ww_HEX2(3) <= \HEX2[3]~output_o\;

ww_HEX2(4) <= \HEX2[4]~output_o\;

ww_HEX2(5) <= \HEX2[5]~output_o\;

ww_HEX2(6) <= \HEX2[6]~output_o\;
END structure;


