library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_top_level is
end tb_top_level;

architecture bhv of tb_top_level is
    constant CLK_PERIOD  : time    := 20 ns; --50mhz
    constant CLK_DIVISOR : integer := 10;

    signal CLOCK_50 : std_logic := '0';
    signal Reset    : std_logic := '1';
    signal KEY      : std_logic_vector(1 downto 0) := "11";
    signal SW       : std_logic_vector(7 downto 0) := "10000101";
    signal LEDR     : std_logic_vector(8 downto 0);
    signal HEX0     : std_logic_vector(6 downto 0);
    signal HEX1     : std_logic_vector(6 downto 0);
    signal HEX2     : std_logic_vector(6 downto 0);

    component top_level is
        generic (clk_divisor : integer := 50000000);
        port (
            CLOCK_50 : in  std_logic;
            Reset    : in  std_logic;
            KEY      : in  std_logic_vector(1 downto 0);
            SW       : in  std_logic_vector(7 downto 0);
            LEDR     : out std_logic_vector(8 downto 0);
            HEX0     : out std_logic_vector(6 downto 0);
            HEX1     : out std_logic_vector(6 downto 0);
            HEX2     : out std_logic_vector(6 downto 0)
        );
    end component;

    procedure wait_cycles(n : integer) is
    begin
        for i in 1 to n loop
            wait until rising_edge(CLOCK_50);
        end loop;
    end procedure;

    procedure wait_secs(n : integer) is
    begin
        for i in 1 to n loop
            wait_cycles(CLK_DIVISOR);
        end loop;
    end procedure;

begin
    UUT: top_level
        generic map (clk_divisor => CLK_DIVISOR)
        port map (
            CLOCK_50 => CLOCK_50,
            Reset    => Reset,
            KEY      => KEY,
            SW       => SW,
            LEDR     => LEDR,
            HEX0     => HEX0,
            HEX1     => HEX1,
            HEX2     => HEX2
        );

    CLOCK_50 <= not CLOCK_50 after CLK_PERIOD / 2;

    stim : process
    begin
        Reset <= '1';
        KEY   <= "11";
        SW    <= "10000101";
        wait_cycles(20);
        Reset <= '0';
        wait_secs(1);
        wait_cycles(2);
        wait_secs(5 + 3 + 2 + 8);

        Reset <= '1';
        SW    <= "00100101";
        wait_cycles(10);
        Reset <= '0';
        wait_secs(1);
        wait_cycles(2);
        wait_secs(2);
        SW <= "00100011";
        wait_secs(2 + 1 + 3 + 2 + 2 + 3 + 2 + 3);

        Reset <= '1';
        SW    <= "00000101";
        wait_cycles(10);
        Reset <= '0';
        wait_secs(1);
        wait_cycles(2);
        KEY(0) <= '0';
        wait_cycles(2);
        KEY(0) <= '1';
        wait_secs(5 + 3 + 2 + 6 + 2);

        Reset <= '1';
        SW    <= "00001010";
        wait_cycles(10);
        Reset <= '0';
        wait_secs(1);
        wait_cycles(2);
        wait_secs(3);
        KEY(1) <= '0';
        wait_cycles(3);
        KEY(1) <= '1';
        wait_cycles(2);

        Reset <= '1';
        SW    <= "00000000";
        wait_cycles(10);
        Reset <= '0';
        wait_secs(1);
        wait_cycles(2);
        wait_secs(1);

        wait;
    end process;

end bhv;
