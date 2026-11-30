-- ============================================================
-- N-bit 4to1 multiplexer - BEHAVIOURAL
--
-- We only describe WHAT it does (a case on S), not which gates
-- build it. Same ports as mux4to1_struct, so the testbench can
-- drive both with the same inputs and compare them.
-- ============================================================
library ieee;
use ieee.std_logic_1164.all;

entity mux4to1_behav is
  generic (
    N : positive := 8
  );
  port (
    A : in  std_logic_vector(N-1 downto 0);
    B : in  std_logic_vector(N-1 downto 0);
    C : in  std_logic_vector(N-1 downto 0);
    D : in  std_logic_vector(N-1 downto 0);
    S : in  std_logic_vector(1 downto 0);
    Y : out std_logic_vector(N-1 downto 0)
  );
end mux4to1_behav;

architecture behavioural of mux4to1_behav is
begin

  -- combinational process: every input read is in the sensitivity list
  process (A, B, C, D, S)
  begin
    case S is
      when "00"   => Y <= A;
      when "01"   => Y <= B;
      when "10"   => Y <= C;
      when "11"   => Y <= D;
      when others => Y <= (others => 'X');  -- S has 'U', 'X', 'Z', ...
    end case;
  end process;

end behavioural;
