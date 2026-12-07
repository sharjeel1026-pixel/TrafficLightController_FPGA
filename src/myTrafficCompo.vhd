library ieee;
use ieee.std_logic_1164.all;

package myTrafficCompo is

    component SRAM is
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
    end component;

    component TrafficController is
        port(
            Clock        : in  std_logic;
            Reset        : in  std_logic;
            tick         : in  std_logic;
            KEY_ped      : in  std_logic;
            KEY_emerg    : in  std_logic;
            green_time   : in  std_logic_vector(3 downto 0);
            Read         : out std_logic;
            Read_Addr    : out std_logic_vector(0 downto 0);
            ns_lights    : out std_logic_vector(2 downto 0);
            ew_lights    : out std_logic_vector(2 downto 0);
            ped_walk     : out std_logic;
            ped_pending  : out std_logic;
            emerg_active : out std_logic;
            count_out    : out std_logic_vector(3 downto 0);
            state_code   : out std_logic_vector(2 downto 0)
        );
    end component;

    component sevenSeg is
        port(
            digit : in  std_logic_vector(3 downto 0);
            seg   : out std_logic_vector(6 downto 0)
        );
    end component;

end myTrafficCompo;