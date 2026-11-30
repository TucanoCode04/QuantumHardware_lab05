-- ============================================================
-- N-bit 4to1 multiplexer - STRUCTURAL (hierarchical), Figure 1
--
--   A --|0\
--       |  |-- U1 --|0\
--   B --|1/         |  |
--        S(0)       |  |-- Y
--   C --|0\         |  |
--       |  |-- U2 --|1/
--   D --|1/          S(1)
--        S(0)
--
--   S = "00" -> A    S = "01" -> B
--   S = "10" -> C    S = "11" -> D
--
-- Hierarchy:
--   mux4to1_struct
--     +-- 3 x mux2to1_nbit
--            +-- N x mux2to1_1bit (gates)
-- ============================================================
library ieee;
use ieee.std_logic_1164.all;

entity mux4to1_struct is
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
end mux4to1_struct;

architecture structural of mux4to1_struct is

  component mux2to1_nbit is
    generic (
      N : positive := 8
    );
    port (
      U1 : in  std_logic_vector(N-1 downto 0);
      U2 : in  std_logic_vector(N-1 downto 0);
      S  : in  std_logic;
      Y  : out std_logic_vector(N-1 downto 0)
    );
  end component;

  -- outputs of the first stage
  signal U1, U2 : std_logic_vector(N-1 downto 0);

begin

  -- first stage: S(0) chooses inside each pair
  mux_AB : mux2to1_nbit
    generic map (N => N)
    port map (U1 => A, U2 => B, S => S(0), Y => U1);

  mux_CD : mux2to1_nbit
    generic map (N => N)
    port map (U1 => C, U2 => D, S => S(0), Y => U2);

  -- second stage: S(1) chooses between the two pairs
  mux_out : mux2to1_nbit
    generic map (N => N)
    port map (U1 => U1, U2 => U2, S => S(1), Y => Y);

end structural;
