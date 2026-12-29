----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/21/2026 03:48:36 PM
-- Design Name: 
-- Module Name: black_box - Behavioral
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

entity black_box is
 Port (datain,clk,clken,reset : in std_logic;
       dataout: out std_logic; 
       leds: out std_logic_vector(2 downto 0);
       sequenceDetected : out std_logic_vector (2 downto 0)
  );
end black_box;

architecture Behavioral of black_box is
type state_t is (STATE0, STATE1, STATE2, STATE3, STATE4, STATE5, STATE6, STATE7);
signal next_state, state : state_t := STATE0;
signal b0, b1, b2 : std_logic := '0';
signal step : std_logic;
begin
process(clk)
begin
if rising_edge(clk) then
    b0 <= clken;
    b1 <= b0;
    b2 <= b1;
    end if;
end process;
step <= b1 and not b2;
process(clk, reset)
begin
    if reset = '1' then
        state <= STATE0;
    elsif rising_edge(clk) then
        if step = '1' then
            state <= next_state;
        end if;
    end if;
end process;
dataout <= datain;

with next_state select
    leds <= "000" when STATE0,
            "001" when STATE1,
            "010" when STATE2,
            "011" when STATE3,
            "100" when STATE4,
            "101" when STATE5,
            "110" when STATE6,
            "111" when STATE7;

process(state, datain)
begin


next_state <= state;
sequenceDetected <= "000";
case state is
    when STATE0 =>
        if datain = '1'  then
            next_state <= STATE0;            
        elsif datain ='0' then
            next_state <= STATE1;           
        end if;
        
    when STATE1 =>
        if datain = '1' then
            next_state <= STATE3;          
        elsif datain = '0' then
            next_state <= STATE2;        
        end if;
        
    when STATE2 =>
        if datain = '1' then
            next_state <= STATE3;     
        else
            next_state <= STATE4;         
        end if;
        
    when STATE3 =>
        if datain = '1'  then
            next_state <= STATE0;         
        else  
            next_state <= STATE5;  
        end if;
        
    when STATE4 =>
        if datain = '1'  then
            next_state <= STATE3;     
        else
            next_state <= STATE6;    
        end if;
        
    when STATE5 =>
        if datain = '1'  then
            next_state <= STATE3;        
        else 
            next_state <= STATE7;  
        end if;   
        
    when STATE6 =>
        if datain = '1'  then
            next_state <= STATE0;
            sequenceDetected <= "010";
        else
            next_state <= STATE6;
        end if;   
        
    when STATE7 =>
        if datain = '1' then
            next_state <= STATE0;
            sequenceDetected <= "010";
        else
            next_state <= STATE4;
        end if;   
     end case;
end process;

end Behavioral;
