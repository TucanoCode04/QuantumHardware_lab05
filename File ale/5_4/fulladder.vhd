LIBRARY ieee;
USE ieee.std_logic_1164.all;
ENTITY fulladder IS
PORT (A,B,Cin : IN STD_LOGIC;
S,Cout : OUT STD_LOGIC);
END fulladder;
ARCHITECTURE Behaviour OF fulladder IS
COMPONENT halfadder IS
PORT (A,B : IN STD_LOGIC;
S,Cout : OUT STD_LOGIC);
END COMPONENT;
SIGNAL C0_tmp, C1_tmp, S_tmp : STD_LOGIC;
BEGIN
H0: halfadder PORT MAP(A, B, S_tmp, C0_tmp);
H1: halfadder PORT MAP(S_tmp, Cin, S, C1_tmp);
Cout <= C0_tmp OR C1_tmp;
END Behaviour;