library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity TrafficController is
    port(
        Clock        : in  std_logic;   -- 50 MHz clock
        Reset        : in  std_logic;
        tick         : in  std_logic;   -- 1 Hz clock tick 
        KEY_ped      : in  std_logic;   -- pedestrian request_KEY0
        KEY_emerg    : in  std_logic;   -- emergency_KEY1
        green_time   : in  std_logic_vector(3 downto 0);  -- SRAM Data_out;
        Read         : out std_logic;   -- SRAM read enable
        Read_Addr    : out std_logic_vector(0 downto 0);   -- SRAM address
        ns_lights    : out std_logic_vector(2 downto 0);   -- 2 1 0 
        ew_lights    : out std_logic_vector(2 downto 0);   -- R Y G 
        ped_walk     : out std_logic;   -- pedestrian walk
        ped_pending  : out std_logic;   -- pedestrian pending_KEY0 pressed
        emerg_active : out std_logic;   -- emergency_KEY1 pressed
        count_out    : out std_logic_vector(3 downto 0);   -- remaining seconds of current state
        state_code   : out std_logic_vector(2 downto 0)    -- state number 
    );
end TrafficController;

architecture bhv of TrafficController is
    type state_type is (                
        st_ns_green, st_ns_yellow, st_all_red_1,
        st_ew_green, st_ew_yellow, st_all_red_2,
        st_ped_walk, st_ped_clear
    );
    signal current_state, next_state : state_type;
    signal count   : std_logic_vector(3 downto 0);
    signal ped_req : std_logic;
begin

    -- Process 1: state register + countdown + pedestrian latch
    process(Clock, Reset)
    begin
	
        if Reset = '1' then
            current_state <= st_ns_green;
            count         <= (others => '0'); -- count starts at 0, first tick reloads it
            ped_req       <= '0'; 	
        elsif rising_edge(Clock) then
            if KEY_ped = '0' then -- KEY0 pressed (active-low)
                ped_req <= '1';
			end if;
			
-- 1s clk
            if tick = '1' then
				
                if count = "0001" then -- last second of current phase
                    current_state <= next_state;
					  
                    if next_state = st_ped_walk then
                        ped_req <= '0'; -- clear, request served
                    end if;
					
                    case next_state is  -- load countdown for the next state
                        when st_ns_green | st_ew_green =>  
                            if green_time = "0000" then
                                count <= "0001";  -- 1sec minimum (safety guard)
                            else
                                count <= green_time;
                            end if;
                        when st_ns_yellow | st_ew_yellow => -- yellow always 3 seconds
                            count <= "0011";
							 
                        when st_all_red_1 | st_all_red_2 | st_ped_clear =>  -- all-red always 2 seconds
                            count <= "0010";
							 
                        when st_ped_walk => -- pedestrian walk always 6 seconds
                            count <= "0110";	 
                    end case;
					
                elsif count = "0000" then    -- count is 0 only on the very first tick after reset
					case current_state is    -- reload count for whichever state we are at
						-- -- same logic as above
						when st_ns_green | st_ew_green =>   
                            if green_time = "0000" then
                                count <= "0001";
                            else
                                count <= green_time;
                            end if; 
                        when st_ns_yellow | st_ew_yellow =>
                            count <= "0011"; 
                        when st_all_red_1 | st_all_red_2 | st_ped_clear =>
                            count <= "0010"; 
                        when st_ped_walk =>
                            count <= "0110"; 
                    end case;
						  
                else 
                    count <= count - 1;
                
				end if;
            end if;
-- 1s clk
        end if;
    end process;

    -- Process 2: next state logic 
    process(current_state, ped_req)
    begin
        -- next_state <= current_state;
        case current_state is
            when st_ns_green  =>
				next_state <= st_ns_yellow;
			when st_ns_yellow =>
				next_state <= st_all_red_1;    
            when st_all_red_1 =>
                if ped_req = '1' then
                    next_state <= st_ped_walk;
                else
                    next_state <= st_ew_green;
                end if;
				
			when st_ew_green  => 
				next_state <= st_ew_yellow;
            when st_ew_yellow => 
				next_state <= st_all_red_2;
            when st_all_red_2 =>
                if ped_req = '1' then
                    next_state <= st_ped_walk;
                else
                    next_state <= st_ns_green;
                end if;
				
            when st_ped_walk  =>
					next_state <= st_ped_clear;
            when st_ped_clear =>
					next_state <= st_ns_green;
        end case;
    end process;

    -- Process 3: output logic
    process(current_state, ped_req, KEY_emerg, count)
    begin
		
		-- default
        Read_Addr    <= "0"; -- NS green duration (addr 0)
        ns_lights    <= "100";
        ew_lights    <= "100";
        ped_walk     <= '0';
        emerg_active <= '0';
        state_code   <= "000";
		  Read         <= '1'; -- SRAM read enabled
		  ped_pending  <= ped_req;-- mirror ped_req directly to pending LED at all times
        count_out    <= count;  -- always show current countdown on HEX display

        case current_state is
			
            when st_ns_green  => 
					state_code <= "000"; 
					Read_Addr <= "0";  --  prefetch Read_Addr for next 
				
            when st_ns_yellow => 
					state_code <= "001";
					Read_Addr <= "1"; -- prefetch 
						
            when st_all_red_1 =>
					state_code <= "010";
					Read_Addr <= "1"; -- prefetch 
					
            when st_ew_green  => 
					state_code <= "011";
					Read_Addr <= "1";
			
				when st_ew_yellow =>
					state_code <= "100";
					Read_Addr <= "0";					
					
            when st_all_red_2 => 
					state_code <= "101"; 	
					Read_Addr <= "0";  
					
            when st_ped_walk  => 
					state_code <= "110"; 
					Read_Addr <= "0";  					
					
            when st_ped_clear =>
					state_code <= "111"; 
					Read_Addr <= "0";				
        end case;

        if KEY_emerg = '0' then    -- KEY1(active-low)
            ns_lights    <= "100";
            ew_lights    <= "100";
            ped_walk     <= '0';
            emerg_active <= '1';
        else -- normal operation
            case current_state is
				
                when st_ns_green  => 
					ns_lights <= "001";
					ew_lights <= "100";
					
                when st_ns_yellow =>
					ns_lights <= "010";
					ew_lights <= "100";
					
                when st_all_red_1 =>
					ns_lights <= "100";
					ew_lights <= "100";
					
                when st_ew_green  =>
					ns_lights <= "100";
					ew_lights <= "001";
					
                when st_ew_yellow =>
					ns_lights <= "100";
					ew_lights <= "010";
					
                when st_all_red_2 =>
					ns_lights <= "100";
					ew_lights <= "100";
					
                when st_ped_walk  =>
					ns_lights <= "100"; 
					ew_lights <= "100"; 
					ped_walk <= '1';  

                when st_ped_clear =>
					ns_lights <= "100";
					ew_lights <= "100";
					 
            end case;
        end if;
    end process;
end bhv;