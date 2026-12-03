LIBRARY ieee;
USE ieee.std_logic_1164.all;
ENTITY AFA IS
PORT (A, A2, B2, Cin : IN STD_LOGIC;
S,Cout : OUT STD_LOGIC);
END AFA;
ARCHITECTURE Behaviour OF AFA IS
COMPONENT fulladder IS
PORT (A,B,Cin : IN STD_LOGIC;
S,Cout : OUT STD_LOGIC);
END COMPONENT;
SIGNAL B, S_tmp, Cout_tmp: STD_LOGIC;
BEGIN
B <= A2 AND B2;
F0 : fulladder PORT MAP(A,B,Cin,S_tmp,Cout_tmp);
S <= S_tmp;
Cout <= Cout_tmp;
END Behaviour;