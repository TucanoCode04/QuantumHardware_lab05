LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY b12to1MUX IS
PORT ( X : IN STD_LOGIC; 
Y : IN STD_LOGIC;
S: IN STD_LOGIC;
M : OUT STD_LOGIC);
END b12to1MUX;

ARCHITECTURE boolean_dataflow OF b12to1MUX IS
BEGIN
M <= ((NOT S) AND X) OR (S AND Y);

END boolean_dataflow ; 