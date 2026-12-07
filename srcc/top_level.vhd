library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;
use work.mytrafficcompo.all;


entity top_level is
    generic(
        clk_divisor : integer := 50000000
    );
    port(
        CLOCK_50 : in  std_logic;
        Reset    : in  std_logic;
        KEY      : in  std_logic_vector(1 downto 0);
        SW       : in  std_logic_vector(7 downto 0);
        LEDR     : out std_logic_vector(8 downto 0);
        HEX0     : out std_logic_vector(6 downto 0);
        HEX1     : out std_logic_vector(6 downto 0);
        HEX2     : out std_logic_vector(6 downto 0)
    );
end top_level;

architecture bhv of top_level is
    signal clk_counter    : integer range 0 to clk_divisor - 1;
    signal sig_tick       : std_logic;
    signal sw_toggle      : std_logic;
    
	signal sig_write      : std_logic;
    signal sig_write_addr : std_logic_vector(0 downto 0);
    signal sig_data_in    : std_logic_vector(3 downto 0);
    
	signal sig_read       : std_logic;
    signal sig_read_addr  : std_logic_vector(0 downto 0);
    signal sig_data_out   : std_logic_vector(3 downto 0);
    
	signal sig_ns         : std_logic_vector(2 downto 0);
    signal sig_ew         : std_logic_vector(2 downto 0);
    signal sig_walk       : std_logic;
    signal sig_pending    : std_logic;
    signal sig_emerg      : std_logic;
    signal sig_count      : std_logic_vector(3 downto 0);
    signal sig_state      : std_logic_vector(2 downto 0);
    signal sig_state_digit: std_logic_vector(3 downto 0);
    signal sig_ones       : std_logic_vector(3 downto 0);
    signal sig_tens       : std_logic_vector(3 downto 0);
begin

    sig_ones <= std_logic_vector(unsigned(sig_count) mod 10);
    sig_tens <= std_logic_vector(unsigned(sig_count) / 10);
    sig_state_digit <= '0' & sig_state;
	
	-- LEDR mapping: [2:0]=NS G/Y/R, [5:3]=EW G/Y/R, [6]=walk, [7]=pending, [8]=emergency
    LEDR(2 downto 0) <= sig_ns;
    LEDR(5 downto 3) <= sig_ew;
    LEDR(6)          <= sig_walk;
    LEDR(7)          <= sig_pending;
    LEDR(8)          <= sig_emerg;

--  clk_divisor
    process(CLOCK_50, Reset)
    begin
        if Reset = '1' then
            clk_counter <= 0;
            sig_tick    <= '0';
        elsif rising_edge(CLOCK_50) then
            sig_tick <= '0';
            if clk_counter = clk_divisor - 1 then
                clk_counter <= 0;
                sig_tick    <= '1';
            else
                clk_counter <= clk_counter + 1;
            end if;
        end if;
    end process;
--

--  switch loader
    sig_write <= '1';   -- SRAM write enable
    process(CLOCK_50, Reset)
    begin
        if Reset = '1' then
            sw_toggle      <= '0';   
            sig_write_addr <= "0";
            sig_data_in    <= (others => '0');
        elsif rising_edge(CLOCK_50) then
            if sw_toggle = '0' then
                sig_write_addr <= "0";
                sig_data_in    <= SW(3 downto 0);
            else
                sig_write_addr <= "1";
                sig_data_in    <= SW(7 downto 4);
            end if;
            sw_toggle <= not sw_toggle; -- toggling because we can write at one data at a time
        end if;
    end process;
--

    U1: SRAM port map (
        Clock      => CLOCK_50,
        Enable     => '1',
        Read       => sig_read,
        Write      => sig_write,
        Read_Addr  => sig_read_addr,
        Write_Addr => sig_write_addr,
        Data_in    => sig_data_in,
        Data_out   => sig_data_out
    );

    U2: TrafficController port map (
        Clock        => CLOCK_50,
        Reset        => Reset,
        tick         => sig_tick,
        KEY_ped      => KEY(0),
        KEY_emerg    => KEY(1),
        green_time   => sig_data_out,
        Read         => sig_read,
        Read_Addr    => sig_read_addr,
        ns_lights    => sig_ns,
        ew_lights    => sig_ew,
        ped_walk     => sig_walk,
        ped_pending  => sig_pending,
        emerg_active => sig_emerg,
        count_out    => sig_count,
        state_code   => sig_state
    );

    U3: sevenSeg port map (
        digit => sig_ones,
        seg   => HEX0
    );

    U4: sevenSeg port map (
        digit => sig_tens,
        seg   => HEX1
    );

    U5: sevenSeg port map (
        digit => sig_state_digit,
        seg   => HEX2
    );

end bhv;