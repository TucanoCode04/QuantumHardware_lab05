LIBRARY ieee;
USE ieee.std_logic_1164.all;
ENTITY AAFA IS
PORT (A1, A2, B1, B2, Cin : IN STD_LOGIC;
S,Cout : OUT STD_LOGIC);
END AAFA;
ARCHITECTURE Behaviour OF AAFA IS
COMPONENT fulladder IS
PORT (A,B,Cin : IN STD_LOGIC;
S,Cout : OUT STD_LOGIC);
END COMPONENT;
SIGNAL A, B, S_tmp, Cout_tmp: STD_LOGIC;
BEGIN
A <= A1 AND B1;
B <= A2 AND B2;
F0 : fulladder PORT MAP(A,B,Cin,S_tmp,Cout_tmp);
S <= S_tmp;
Cout <= Cout_tmp;
END Behaviour;