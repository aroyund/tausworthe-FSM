----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/16/2026 01:13:52 PM
-- Design Name: 
-- Module Name: FSM_tb - Behavioral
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

entity FSM_tb is
--  Port ( );
end FSM_tb;

architecture Behavioral of FSM_tb is
signal clk, reset, busy, self_test, startup, sleep, request, secureChannel, attackDetected : std_logic := '0';
signal rgb : std_logic_vector(2 downto 0);

constant BLUE : std_logic_vector(2 downto 0) := "001";
constant GREEN : std_logic_vector(2 downto 0) := "010";
constant RED : std_logic_vector(2 downto 0) := "100";
constant YELLOW : std_logic_vector(2 downto 0) := "110";
constant WHITE : std_logic_vector(2 downto 0) := "111";
constant clk_period : time := 20ns;
begin
clk <= not clk after clk_period/2;

dut: ENTITY work.finite_state_machine(Behavioral) PORT MAP(clk => clk, 
             reset => reset, busy => busy, self_test => self_test,
             startup => startup, sleep => sleep, request => request,
             secureChannel => secureChannel, attackDetected => attackDetected, rgb => rgb);
             
stimulus:
process
procedure step(b, st, su, sl, r, sc, ad : std_logic; 
                expected : std_logic_vector(2 downto 0);
                msg : string) is
begin
busy <= b; self_test <= st; startup <= su; sleep <= sl;
request <= r; secureChannel <= sc; attackDetected <= ad;
wait until rising_edge(clk);
wait for 10ns;
assert rgb = expected report "fail: " & msg severity error;
end procedure;

procedure do_reset is
begin 
busy <= '1'; self_test <= '0'; startup <= '0'; sleep <= '0';
request <= '0'; secureChannel <= '0'; attackDetected <= '0';
reset <= '1';
wait until rising_edge(clk);
wait for 10ns;
assert rgb = BLUE report "FAIL: reset should give startup" severity error;
reset <= '0';
end procedure;

begin
do_reset;

step('1', '0', '0', '0', '0', '0', '0', BLUE, "alarm from startup"); --start
step('0', '0', '0', '0', '0', '0', '0', RED, "alarm from startup"); -- alarm from startup
do_reset;
step('1', '0', '0', '0', '0', '0', '0', BLUE, "Startup"); --startup
step('0', '1', '0', '0', '0', '0', '0', YELLOW, "idle from startup"); -- idle from startup

step('0', '1', '0', '1', '0', '0', '0', WHITE, "sleep from idle"); -- sleep from idle
step('0', '1', '0', '1', '1', '0', '0', YELLOW, "idle from sleep"); -- idle from sleep
step('0', '1', '1', '0', '0', '0', '0', BLUE, "startup from idle"); -- startup from idle
step('0', '1', '0', '0', '0', '0', '0', YELLOW, "idle from startup"); -- idle from startup
step('0', '1', '0', '0', '0', '1', '0', GREEN, "secure from idle"); -- secure from idle
step('0', '1', '0', '0', '0', '0', '0', YELLOW, "idle from secure"); -- idle from secure
step('0', '1', '0', '0', '0', '0', '1', RED, "alarm from idle"); -- alarm from idle

do_reset;
step('1', '0', '0', '0', '0', '0', '0', BLUE, "Startup"); --startup
step('0', '1', '0', '0', '0', '0', '0', YELLOW, "idle from startup"); -- idle from startup
step('0', '1', '0', '0', '0', '1', '0', GREEN, "secure from idle"); -- secure from idle
step('0', '1', '0', '1', '0', '0', '0', WHITE, "sleep from secure"); -- sleep from secure
step('0', '1', '0', '1', '1', '0', '0', YELLOW, "idle from sleep"); -- idle from sleep
step('0', '1', '0', '0', '0', '1', '0', GREEN, "secure from idle"); -- secure from idle
step('0', '1', '0', '0', '0', '0', '1', RED, "alarm from secure"); -- alarm from secure


report "testbench finished" severity note;
wait;
end process;

end Behavioral;
