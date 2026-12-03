LIBRARY ieee;
USE ieee.std_logic_1164.all;
ENTITY ctrl_overflow IS
PORT (A,B,S,C : IN STD_LOGIC;
OVF : OUT STD_LOGIC);
END ctrl_overflow;
ARCHITECTURE dataflow OF ctrl_overflow IS
BEGIN
OVF <= (A XNOR B) AND (C XOR S);
END dataflow;