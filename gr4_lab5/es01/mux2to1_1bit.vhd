-- ============================================================
-- 1-bit 2to1 multiplexer, gate level (light-blue box of Figure 1)
--
--   Y = (U1 and not S) or (U2 and S)
--
--   U1 ----------------[AND]--outand1--+
--          S --[NOT]--outnot_S--^      [OR]--- Y
--   U2 ----------------[AND]--outand2--+
--          S ---------------^
-- ============================================================
library ieee;
use ieee.std_logic_1164.all;

entity mux2to1_1bit is
  port (
    U1 : in  std_logic;   -- selected when S = '0'
    U2 : in  std_logic;   -- selected when S = '1'
    S  : in  std_logic;
    Y  : out std_logic
  );
end mux2to1_1bit;

architecture structural of mux2to1_1bit is
  -- internal wires, one per gate output
  signal outnot_S, outand1, outand2 : std_logic;
begin
  outnot_S <= not S;
  outand1  <= U1 and outnot_S;
  outand2  <= U2 and S;
  Y        <= outand1 or outand2;
end structural;
