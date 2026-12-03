LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY LAB3_4 IS
PORT (SW : IN STD_LOGIC_VECTOR(8 DOWNTO 0);		-- SW(3 DOWNTO 0) = A  		SW(7 DOWNTO 4) = B 		SW(8) = Cin 
	HEX0, HEX1, HEX2, HEX3 : OUT STD_LOGIC_VECTOR(6 DOWNTO 0));
END LAB3_4;

ARCHITECTURE Behaviour OF LAB3_4 IS

COMPONENT AAFA IS
PORT (A1, A2, B1, B2, Cin : IN STD_LOGIC;
S,Cout : OUT STD_LOGIC);
END COMPONENT;

COMPONENT AFA IS
PORT (A, A2, B2, Cin : IN STD_LOGIC;
S,Cout : OUT STD_LOGIC);
END COMPONENT;

COMPONENT hexa7seg IS
PORT (S: IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	seg : OUT STD_LOGIC_VECTOR(6 DOWNTO 0));
END COMPONENT;

SIGNAL S_tmp, S_tmp1, S_tmp2 : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL Cout : STD_LOGIC_VECTOR(11 DOWNTO 0);
SIGNAL P : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
P(0) <= SW(0) AND SW(4);
AA0: AAFA PORT MAP(SW(1), SW(0), SW(4), SW(5), SW(8), S_tmp(0), Cout(0));				--F   R
P(1) <= S_tmp(0);																							--I	O
AA1: AAFA PORT MAP(SW(2), SW(1), SW(4), SW(5), Cout(0), S_tmp(1), Cout(1));			--R	W
AA2: AAFA PORT MAP(SW(3), SW(2), SW(4), SW(5), Cout(1), S_tmp(2), Cout(2));			--S
A0: AFA PORT MAP(SW(8), SW(3), SW(5), Cout(2), S_tmp(3), Cout(3));						--T

A1: AFA PORT MAP(S_tmp(1), SW(0), SW(6), SW(8), S_tmp1(0), Cout(4));						--S	R
P(2) <= S_tmp1(0);																						--E	O
A2: AFA PORT MAP(S_tmp(2), SW(1), SW(6), Cout(4), S_tmp1(1), Cout(5));					--C	W
A3: AFA PORT MAP(S_tmp(3), SW(2), SW(6), Cout(5), S_tmp1(2), Cout(6));					--O
A4: AFA PORT MAP(Cout(3), SW(3), SW(6), Cout(6), S_tmp1(3), Cout(7));					--ND

A5: AFA PORT MAP(S_tmp1(1), SW(0), SW(7), SW(8), S_tmp2(0), Cout(8));					--T	R
A6: AFA PORT MAP(S_tmp1(2), SW(1), SW(7), Cout(8), S_tmp2(1), Cout(9));					--H	O
A7: AFA PORT MAP(S_tmp1(3), SW(2), SW(7), Cout(9), S_tmp2(2), Cout(10));				--I	W
A8: AFA PORT MAP(Cout(7), SW(3), SW(7), Cout(10), S_tmp2(3), Cout(11));					--R
P(6 DOWNTO 3) <= S_tmp2(3 DOWNTO 0);																--D
P(7) <= Cout(11);

disp0: hexa7seg PORT MAP (SW(3 DOWNTO 0), HEX0);
disp1: hexa7seg PORT MAP (SW(7 DOWNTO 4), HEX1);
disp2: hexa7seg PORT MAP (P(3 DOWNTO 0), HEX2);
disp3: hexa7seg PORT MAP (P(7 DOWNTO 4), HEX3);

END Behaviour;