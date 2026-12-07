library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity SRAM is
	-- compile-time, generate the hardware structure 
    generic(
        width : integer := 4;
        depth : integer := 2;
        addr  : integer := 1
    );
    port(
        Clock      : in  std_logic;
        Enable     : in  std_logic;
        Read       : in  std_logic;
        Write      : in  std_logic;
        Read_Addr  : in  std_logic_vector(addr-1 downto 0);
        Write_Addr : in  std_logic_vector(addr-1 downto 0);
        Data_in    : in  std_logic_vector(width-1 downto 0);
        Data_out   : out std_logic_vector(width-1 downto 0)
    );
end SRAM;

architecture bhv of SRAM is
    type ram_type is array (0 to depth-1) of std_logic_vector(width-1 downto 0);
    signal tmp_ram : ram_type;
begin
    process(Clock, Read)
    begin
        if rising_edge(Clock) then
            if Enable = '1' then
                if Read = '1' then
                    Data_out <= tmp_ram(conv_integer(Read_Addr));
                else
                    Data_out <= (Data_out'range => 'Z');
                end if;
            end if;
        end if;
    end process;

    process(Clock, Write)
    begin
        if rising_edge(Clock) then
            if Enable = '1' then
                if Write = '1' then
                    tmp_ram(conv_integer(Write_Addr)) <= Data_in;
                end if;
            end if;
        end if;
    end process;
end bhv;

--      addr0: NS(from SW[3:0])
--      addr1: EW(from SW[7:4]).
