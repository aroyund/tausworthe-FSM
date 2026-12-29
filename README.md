# tausworthe-FSM

A pseudo-random number generator and finite state machines written in VHDL and tested on a Zybo Z7 FPGA board.

Tausworthe generator: three shift-and-XOR components, XORed together to produce each pseudo-random value.
Secure element FSM: a Moore machine with states including startup, idle, secure channel, sleep and alarm. Attack detection has the highest priority.
FSM upgrades: an asynchronous reset button, a 1 Hz flashing RGB LED in the alarm state, and a 15-second countdown that wakes the device from sleep to idle.
Reverse-engineered FSM: a Mealy machine recreated in VHDL from the behaviour of a provided bitstream.

Parts 1 and 2 were simulated with VHDL testbenches.
Parts 3 and 4 were checked manually on the board.
An Analog Discovery 2 (WaveForms) drove inputs through a Pmod port.
