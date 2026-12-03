LIBRARY ieee;
USE ieee.std_logic_1164.all;
ENTITY CBA IS
PORT (A,B : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
Cin : IN STD_LOGIC;
S : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
Cout : OUT STD_LOGIC);
END CBA;
ARCHITECTURE Dataflow OF CBA IS

COMPONENT fulladder IS
PORT (A,B,Cin : IN STD_LOGIC;
S,Cout : OUT STD_LOGIC);
END COMPONENT;

COMPONENT b12to1mux IS
PORT ( X : IN STD_LOGIC; 
Y : IN STD_LOGIC;
S: IN STD_LOGIC;
M : OUT STD_LOGIC);
END COMPONENT;

SIGNAL C: STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL Propagate: STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL Cbypass: STD_LOGIC_VECTOR(2 DOWNTO 0);

BEGIN


F0: fulladder PORT MAP(A(0), B(0), Cin, S(0), C(0));
F1: fulladder PORT MAP(A(1), B(1), C(0), S(1), C(1));
F2: fulladder PORT MAP(A(2), B(2), C(1), S(2), C(2));
F3: fulladder PORT MAP(A(3), B(3), C(2), S(3), C(3));
F4: fulladder PORT MAP(A(4), B(4), Cbypass(0), S(4), C(4));
F5: fulladder PORT MAP(A(5), B(5), C(4), S(5), C(5));
F6: fulladder PORT MAP(A(6), B(6), C(5), S(6), C(6));
F7: fulladder PORT MAP(A(7), B(7), C(6), S(7), C(7));
F8: fulladder PORT MAP(A(8), B(8), Cbypass(1), S(8), C(8));
F9: fulladder PORT MAP(A(9), B(9), C(8), S(9), C(9));
F10: fulladder PORT MAP(A(10), B(10), C(9), S(10), C(10));
F11: fulladder PORT MAP(A(11), B(11), C(10), S(11), C(11));
F12: fulladder PORT MAP(A(12), B(12), Cbypass(2), S(12), C(12));
F13: fulladder PORT MAP(A(13), B(13), C(12), S(13), C(13));
F14: fulladder PORT MAP(A(14), B(14), C(13), S(14), C(14));
F15: fulladder PORT MAP(A(15), B(15), C(14), S(15), C(15));

mux0: b12to1mux PORT MAP(C(3), C(0), Propagate(0), Cbypass(0));
mux1: b12to1mux PORT MAP(C(7), C(4), Propagate(1), Cbypass(1));
mux2: b12to1mux PORT MAP(C(11), C(8), Propagate(2), Cbypass(2));
mux3: b12to1mux PORT MAP(C(15), C(12), Propagate(3), Cout);				 --"Cbypass(3)"

Propagate(0) <= (A(0) XOR B(0)) AND (A(1) XOR B(1)) AND (A(2) XOR B(2)) AND (A(3) XOR B(3)); 		  --p0p1p2p3
Propagate(1) <= (A(4) XOR B(4)) AND (A(5) XOR B(5)) AND (A(6) XOR B(6)) AND (A(7) XOR B(7));  		  --p4p5p6p7
Propagate(2) <= (A(8) XOR B(8)) AND (A(9) XOR B(9)) AND (A(10) XOR B(10)) AND (A(11) XOR B(11));	  --p8p9p10p11
Propagate(3) <= (A(12) XOR B(12)) AND (A(13) XOR B(13)) AND (A(14) XOR B(14)) AND (A(15) XOR B(15)); --p12p13p14p15



END Dataflow;