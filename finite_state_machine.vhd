----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/16/2026 12:45:02 PM
-- Design Name: 
-- Module Name: finite_state_machine - Behavioral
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

entity finite_state_machine is
Port (
clk : in std_logic;
reset : in std_logic;
busy : in std_logic;
self_test : in std_logic;
startup : in std_logic;
sleep : in std_logic;
request : in std_logic;
secureChannel : in std_logic;
attackDetected : in std_logic; 
rgb : out std_logic_vector(2 downto 0) := (others => '0')
);
end finite_state_machine;

architecture Behavioral of finite_state_machine is
type state_t is (STATE_STARTUP, STATE_SECURE_CHANNEL, STATE_ALARM, STATE_IDLE, STATE_SLEEP);
signal state, next_state : state_t := STATE_STARTUP;
begin
process(clk, reset)
begin

if reset = '1' then
    state <= STATE_STARTUP;
elsif rising_edge(clk) then
    state <= next_state;
end if;
end process;
process(state, busy, self_test, startup, sleep, request, secureChannel, attackDetected)
begin
next_state <= state;
case state is

    when STATE_STARTUP =>
        if busy = '0' then
            if self_test = '1' then
                next_state <= STATE_IDLE;
            else
                next_state <= STATE_ALARM;
            end if;
        end if;
        
    when STATE_IDLE =>
        if attackDetected = '1' then
            next_state <= STATE_ALARM;
        elsif startup = '1' then
            next_state <= STATE_STARTUP;
        elsif sleep = '1' then
            next_state <= STATE_SLEEP;
        elsif secureChannel = '1' then
            next_state <= STATE_SECURE_CHANNEL;
        end if;
     
     when STATE_SLEEP =>
        if request = '1' then
            next_state <= STATE_IDLE;
        end if;
     
     when STATE_SECURE_CHANNEL =>
        if attackDetected = '1' then
            next_state <= STATE_ALARM;
        elsif sleep = '1' then
            next_state <= STATE_SLEEP;
        elsif busy = '0' and self_test = '1' and secureChannel = '0' then
            next_state <= STATE_IDLE;
        end if;
        
     when STATE_ALARM =>
        null;
     end case;
end process;

with state select
   rgb <= "001" when STATE_STARTUP, 
   "010" when STATE_SECURE_CHANNEL,
   "100" when STATE_ALARM,
   "110" when STATE_IDLE,
   "111" when STATE_SLEEP;
   
end Behavioral;

