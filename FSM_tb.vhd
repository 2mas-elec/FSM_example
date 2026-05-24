library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FSM_tb is
    end FSM_tb;
architecture bhv of FSM_tb is
    signal clk,reset,x,z : std_logic := '0';

    component FSM port(
        clk,reset,x : in std_logic;
        z : out std_logic
    );
    end component;
    begin
        uut: FSM port map(
            clk => clk,
            reset => reset,
            x => x,
            z => z
        );
        process
        begin
            x <= '0';wait for 1ns; x <= '0';wait for 1ns;x <= '0';wait for 1ns;x <= '0';wait for 1ns;
            x <= '0';wait for 1ns; x <= '0';wait for 1ns;x <= '0';wait for 1ns;x <= '1';wait for 1ns;
            x <= '0';wait for 1ns; x <= '0';wait for 1ns;x <= '1';wait for 1ns;x <= '0';wait for 1ns;
            x <= '0';wait for 1ns; x <= '0';wait for 1ns;x <= '1';wait for 1ns;x <= '1';wait for 1ns;
            x <= '0';wait for 1ns; x <= '1';wait for 1ns;x <= '0';wait for 1ns;x <= '0';wait for 1ns;
            x <= '0';wait for 1ns; x <= '1';wait for 1ns;x <= '0';wait for 1ns;x <= '1';wait for 1ns;
            x <= '0';wait for 1ns; x <= '1';wait for 1ns;x <= '1';wait for 1ns;x <= '0';wait for 1ns;
            x <= '0';wait for 1ns; x <= '1';wait for 1ns;x <= '1';wait for 1ns;x <= '1';wait for 1ns;
            x <= '1';wait for 1ns; x <= '0';wait for 1ns;x <= '0';wait for 1ns;x <= '0';wait for 1ns;
            x <= '1';wait for 1ns; x <= '0';wait for 1ns;x <= '0';wait for 1ns;x <= '1';wait for 1ns;
            x <= '1';wait for 1ns; x <= '0';wait for 1ns;x <= '1';wait for 1ns;x <= '0';wait for 1ns;
            x <= '1';wait for 1ns; x <= '0';wait for 1ns;x <= '1';wait for 1ns;x <= '1';wait for 1ns;
            x <= '1';wait for 1ns; x <= '1';wait for 1ns;x <= '0';wait for 1ns;x <= '0';wait for 1ns;
            x <= '1';wait for 1ns; x <= '1';wait for 1ns;x <= '0';wait for 1ns;x <= '1';wait for 1ns;
            x <= '1';wait for 1ns; x <= '1';wait for 1ns;x <= '1';wait for 1ns;x <= '0';wait for 1ns;
            x <= '1';wait for 1ns; x <= '1';wait for 1ns;x <= '1';wait for 1ns;x <= '1';wait for 1ns;
            end process;
    end bhv;
