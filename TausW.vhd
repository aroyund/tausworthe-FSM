----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/07/2026 01:17:02 PM
-- Design Name: 
-- Module Name: Lab2_TausW - Behavioral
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

entity Lab2_TausW is

    generic(
    shift1:  natural := 13;
    shift2:  natural := 19;
    shift3: natural := 12;
    C: std_logic_vector(31 downto 0) := x"FFFFFFFE";
    Seed: std_logic_vector(31 downto 0) := x"A5A51744"
    );
  Port (  
    reset: in std_logic;  
    clock: in std_logic;
    outp: out std_logic_vector(31 downto 0)
  );
end Lab2_TausW;

architecture Behavioral of Lab2_TausW is
signal state : unsigned(31 downto 0) := unsigned(Seed);
signal s1, s2, s3 : unsigned(31 downto 0);
begin

s1 <= shift_left(state, shift1) xor state;
s2 <= shift_right(s1, shift2);
s3 <= shift_left(state and unsigned(C), shift3);
process(clock)

begin

if rising_edge(clock) then
    if(reset = '1') then
        state <= unsigned(Seed);
    else
        state <= s2 xor s3;
    end if;
end if;
end process;

outp <= std_logic_vector(state);
end Behavioral;
