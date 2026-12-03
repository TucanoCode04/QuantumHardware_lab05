LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY LAB3_3_CBA_tb IS
END LAB3_3_CBA_tb;

ARCHITECTURE Behaviour OF LAB3_3_CBA_tb IS
COMPONENT LAB3_3_CBA IS
PORT (AA,BB : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
Cin : IN STD_LOGIC;
KEY0, KEY1 : IN STD_LOGIC; -- key0 reset, key1 clock
LEDR9 : OUT STD_LOGIC;
S : OUT STD_LOGIC_VECTOR(15 DOWNTO 0));
END COMPONENT;

SIGNAL AA_tb,BB_tb, S_tb : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL Cin_tb, LEDR9_tb : STD_LOGIC;
SIGNAL KEY0_tb, KEY1_tb : STD_LOGIC; -- key0 reset, key1 clock
	
BEGIN
dut: LAB3_3_CBA PORT MAP (AA_tb,BB_tb, Cin_tb, KEY0_tb, KEY1_tb, LEDR9_tb, S_tb);
PROCESS
 BEGIN
Cin_tb <= '0';
 KEY0_tb <= '1';
 KEY1_tb <= '1';
 AA_tb <= "0111111111111100"; -- +7FFC in hedadecimal
 BB_tb <= "0000000000000100"; -- +4 in hexadecimal (ovf)
 WAIT for 5 ns;
 KEY0_tb <= '1';
 KEY1_tb <= '0';
 WAIT for 5 ns;
 KEY1_tb <= '1';
 WAIT for 5 ns;
 KEY1_tb <= '0';
 WAIT for 5 ns;
 KEY0_tb <= '0';
 KEY1_tb <= '1';
 WAIT for 5 ns;
 KEY1_tb <= '0';
 WAIT for 5 ns;
 KEY1_tb <= '1';
 WAIT for 5 ns;
 KEY1_tb <= '0';
 WAIT for 5 ns;
 KEY1_tb <= '1';
 WAIT for 5 ns;
 KEY1_tb <= '0';
 WAIT for 5 ns;
 
 KEY0_tb <= '1';
 KEY1_tb <= '1';
 AA_tb <= "0001001001001000";  -- +1248 in hexadecimal
 BB_tb <= "0000110100000111";  -- +D07  in hexadecimal
 WAIT for 5 ns;
 KEY0_tb <= '1';
 KEY1_tb <= '0';
 WAIT for 5 ns;
 KEY1_tb <= '1';
 WAIT for 5 ns;
 KEY1_tb <= '0';
 WAIT for 5 ns;
 KEY0_tb <= '0';
 KEY1_tb <= '1';
 WAIT for 5 ns;
 KEY1_tb <= '0';
 WAIT for 5 ns;
 KEY1_tb <= '1';
 WAIT for 5 ns;
 KEY1_tb <= '0';
 WAIT for 5 ns;
 KEY1_tb <= '1';
 WAIT for 5 ns;
 KEY1_tb <= '0';
 WAIT for 5 ns;

 KEY0_tb <= '1';
 KEY1_tb <= '1';
 AA_tb <= "0100011000111011";  -- +463B in hexadecimal
 BB_tb <= "1011011111000101";  -- -483B in hexadecimal (B7C5)
 WAIT for 5 ns;
 KEY0_tb <= '1';
 KEY1_tb <= '0';
 WAIT for 5 ns;
 KEY1_tb <= '1';
 WAIT for 5 ns;
 KEY1_tb <= '0';
 WAIT for 5 ns;
 KEY0_tb <= '0';
 KEY1_tb <= '1';
 WAIT for 5 ns;
 KEY1_tb <= '0';
 WAIT for 5 ns;
 KEY1_tb <= '1';
 WAIT for 5 ns;
 KEY1_tb <= '0';
 WAIT for 5 ns;
 KEY1_tb <= '1';
 WAIT for 5 ns;
 KEY1_tb <= '0';
 WAIT for 5 ns;
 WAIT;
 END PROCESS;
END Behaviour;