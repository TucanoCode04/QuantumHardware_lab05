-- ============================================================
-- N-bit 2to1 multiplexer (pink box of Figure 1)
--
-- N copies of mux2to1_1bit, one per bit, all sharing the same
-- select line S. "for ... generate" creates the copies.
-- ============================================================
library ieee;
use ieee.std_logic_1164.all;

entity mux2to1_nbit is
  generic (
    N : positive := 8
  );
  port (
    U1 : in  std_logic_vector(N-1 downto 0);  -- selected when S = '0'
    U2 : in  std_logic_vector(N-1 downto 0);  -- selected when S = '1'
    S  : in  std_logic;
    Y  : out std_logic_vector(N-1 downto 0)
  );
end mux2to1_nbit;

architecture structural of mux2to1_nbit is

  component mux2to1_1bit is
    port (
      U1 : in  std_logic;
      U2 : in  std_logic;
      S  : in  std_logic;
      Y  : out std_logic
    );
  end component;

begin

  gen_bits : for i in 0 to N-1 generate
    mux_i : mux2to1_1bit
      port map (
        U1 => U1(i),
        U2 => U2(i),
        S  => S,
        Y  => Y(i)
      );
  end generate gen_bits;

end structural;
