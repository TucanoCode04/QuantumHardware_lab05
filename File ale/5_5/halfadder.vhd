LIBRARY ieee;
USE ieee.std_logic_1164.all;
ENTITY halfadder IS
PORT (A,B : IN STD_LOGIC;
S,Cout : OUT STD_LOGIC);
END halfadder;
ARCHITECTURE dataflow OF halfadder IS
BEGIN
PROCESS (A,B) IS
BEGIN
S <= (NOT(A) AND B) OR (A AND NOT(B));
Cout <= A AND B;
END PROCESS;
END dataflow;