----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/07/2026 03:19:40 PM
-- Design Name: 
-- Module Name: lab2_taus_tb - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity lab2_taus_tb is
--  Port ( );
end lab2_taus_tb;

architecture Behavioral of lab2_taus_tb is
signal clk : std_logic := '0';
signal reset : std_logic := '1';
signal output_tb : std_logic_vector(31 downto 0);
constant clk_period : time := 20 ns;

begin
clk <= not clk after clk_period/2;
    dut: ENTITY work.Tausworth(Behavioral) port map(clock => clk, reset => reset, taus_out => output_tb);
    stimulus:
    
    
    process
    begin
    reset <= '1';
    wait for 3*clk_period;
    reset <= '0';
    wait for 10*clk_period;
    reset <= '1';
    wait for 2*clk_period;
    reset <= '0';
    wait for 20*clk_period;
    wait;
    end process;
end Behavioral;
