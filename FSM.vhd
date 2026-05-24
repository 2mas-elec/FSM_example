--Detection of a series of bits '10110'
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FSM is
    port(
        clk,reset,x : in std_logic;
        z : out std_logic
    );
end FSM;
architecture bhv of FSM is
    type state_type is (S0,S1,S2,S3,S4);
    signal current_state,next_state : state_type;
    begin
        process(clk,reset)
        begin
            if reset = '1' then current_state <= S0;
            elsif rising_edge(clk) then current_state <= next_state;
            end if;
        end process;
        process(current_state,x)
        begin
            case current_state is
                when S0 =>
                    if x='1' then next_state <= S1;
                    else next_state <= S0;
                    end if;
                when S1 =>
                    if x='0' then next_state <= S2;
                    elsif x='1' then next_state <= S1;
                    end if;
                when S2 =>
                    if x='1' then next_state <= S3;
                    elsif x='0' then next_state <= S0;
                    end if;
                when S3 =>
                    if x='1' then next_state <= S4;
                    elsif x='0' then next_state <= S2;
                    end if;
                when S4 =>
                    if x='0' then next_state <= S2;
                    elsif x='1' then next_state <= S1;
                    end if;
                end case;
            end process;
    z<= '1' when current_state = S4 else '0';
    end bhv;
                        

