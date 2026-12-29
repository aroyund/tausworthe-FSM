----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/16/2026 12:45:02 PM
-- Design Name: 
-- Module Name: FSM_upg Behavioral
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

entity FSM_upg is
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
end FSM_upg;

architecture Behavioral of FSM_upg is
type state_t is (STATE_STARTUP, STATE_SECURE_CHANNEL, STATE_ALARM, STATE_IDLE, STATE_SLEEP);
signal state, next_state : state_t := STATE_STARTUP;

constant clk_freq : positive := 125000000;

constant sleep_cycle : positive := clk_freq * 15;
signal sleep_count : natural range 0 to sleep_cycle := sleep_cycle;
signal wake : std_logic;

constant half_period : positive := clk_freq / 2;
type flash_t is (flash_on, flash_off);
signal flash_state, flash_next : flash_t := flash_off;
signal flash_count : natural range 0 to half_period - 1 := 0;
signal flash_tick : std_logic;
signal alarm_active : std_logic;

begin
process(clk, reset)
begin

if reset = '1' then
    state <= STATE_STARTUP;
elsif rising_edge(clk) then
    state <= next_state;
end if;
end process;

process(state, busy, self_test, startup, sleep, request, secureChannel, attackDetected, wake)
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
        if request = '1' or wake = '1' then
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

process(clk, reset)
begin
if reset = '1' then
    sleep_count <= sleep_cycle;
elsif rising_edge(clk) then
    if state /= STATE_SLEEP then
        sleep_count <= sleep_cycle;
    elsif sleep_count /= 0 then
        sleep_count <= sleep_count - 1;
    end if;
end if;
end process;

wake <= '1' when (state = STATE_SLEEP and sleep_count = 0) else '0';

alarm_active <= '1' when state = STATE_ALARM else '0';
flash_tick <= '1' when flash_count = half_period - 1 else '0';

process(clk, reset)
begin
if reset = '1' then
    flash_count <= 0;
elsif rising_edge(clk) then
    if alarm_active = '0' or flash_tick = '1' then
        flash_count <= 0;
    else
        flash_count <= flash_count + 1;
    end if;
end if;
end process;

process(clk, reset)
begin
if reset = '1' then
    flash_state <= flash_off;
elsif rising_edge(clk) then
    flash_state <= flash_next;
end if;
end process;

process(flash_state, alarm_active, flash_tick)
begin
flash_next <= flash_state;
if alarm_active = '0' then
    flash_next <= flash_off;
else
    case flash_state is
        when flash_off =>
            if flash_tick = '1' then
                flash_next <= flash_on;
            end if;
        when flash_on =>
            if flash_tick = '1' then
                flash_next <= flash_off;
            end if;
        end case;
    end if;
end process;

process(state, flash_state)
begin
case state is
    when STATE_STARTUP => rgb <= "001";
    when STATE_IDLE => rgb <= "110";
    when STATE_SLEEP => rgb <= "111";
    when STATE_SECURE_CHANNEL => rgb <= "010";
    when STATE_ALARM =>
        if flash_state = flash_on then
            rgb <= "100";
        else
            rgb <= "000";
        end if;
    end case;
end process;
   
end Behavioral;

