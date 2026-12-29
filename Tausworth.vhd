----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/07/2026 03:28:05 PM
-- Design Name: 
-- Module Name: Tausworth - Behavioral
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
use IEEE.NUMERIC_STD.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values


-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Tausworth is

  Port (
    reset: in std_logic;  
    clock: in std_logic;
    taus_out: out std_logic_vector(31 downto 0)
   );
end Tausworth;

architecture Behavioral of Tausworth is
    signal taus1_out : std_logic_vector(31 downto 0) := (others => '0');
    signal taus2_out : std_logic_vector(31 downto 0) := (others => '0');
    signal taus3_out : std_logic_vector(31 downto 0) := (others => '0');
begin

  taus1: entity work.Lab2_TausW(Behavioral) generic map(shift1 =>13, shift2 => 19, shift3 => 12, C => x"FFFFFFFE", Seed => x"A5A51744") 
    port map(reset => reset, clock => clock, outp => taus1_out);
    taus2: entity work.Lab2_TausW(Behavioral) generic map(shift1 =>2, shift2 => 25, shift3 => 4, C => x"FFFFFFF8", Seed => x"5A5A1744") 
    port map(reset => reset, clock => clock, outp => taus2_out);
    taus3 : entity work.Lab2_TausW(Behavioral) generic map(shift1 =>3, shift2 => 11, shift3 => 17, C => x"FFFFFFF0", Seed => x"C3C31744") 
    port map(reset => reset, clock => clock, outp => taus3_out);
    
    taus_out <= taus1_out xor taus2_out xor taus3_out;

end Behavioral;
