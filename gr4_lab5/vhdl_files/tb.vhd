-- ============================================================
-- Testbench for the 8-bit 4to1 mux (structural AND behavioural)
--
-- Both DUTs get the same inputs; at every step we check
--   Y_struct = expected   and   Y_behav = expected
-- so the simulation tells us by itself if something is wrong
-- (no need to inspect the waves by eye, although we save them).
--
-- Test plan:
--  1) Exhaustive per bit: every bit-slice of the mux has 6 inputs
--     (A(i), B(i), C(i), D(i), S1, S0) -> 2^6 = 64 combinations.
--     We drive all the bits with the same values, so 64 steps
--     test ALL combinations of EVERY slice.
--  2) Distinct patterns: A, B, C, D all different and not
--     symmetric, so swapped/crossed wires between bits or
--     between inputs would be caught.
-- ============================================================
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mux4to1 is
end tb_mux4to1;

architecture sim of tb_mux4to1 is

  constant N : positive := 8;

  component mux4to1_struct is
    generic (N : positive := 8);
    port (
      A, B, C, D : in  std_logic_vector(N-1 downto 0);
      S          : in  std_logic_vector(1 downto 0);
      Y          : out std_logic_vector(N-1 downto 0)
    );
  end component;

  component mux4to1_behav is
    generic (N : positive := 8);
    port (
      A, B, C, D : in  std_logic_vector(N-1 downto 0);
      S          : in  std_logic_vector(1 downto 0);
      Y          : out std_logic_vector(N-1 downto 0)
    );
  end component;

  signal A, B, C, D         : std_logic_vector(N-1 downto 0) := (others => '0');
  signal S                  : std_logic_vector(1 downto 0)   := "00";
  signal Y_struct, Y_behav  : std_logic_vector(N-1 downto 0);
  signal Y_expected         : std_logic_vector(N-1 downto 0);  -- shown in the wave

  -- std_logic_vector -> "01011010" (VHDL-93 has no to_string for vectors)
  function to_str(v : std_logic_vector) return string is
    variable r : string(1 to v'length);
    variable k : positive := 1;
  begin
    for i in v'range loop
      r(k) := std_logic'image(v(i))(2);  -- image is "'1'", take the middle char
      k := k + 1;
    end loop;
    return r;
  end function;

begin

  DUT_struct : mux4to1_struct
    generic map (N => N)
    port map (A => A, B => B, C => C, D => D, S => S, Y => Y_struct);

  DUT_behav : mux4to1_behav
    generic map (N => N)
    port map (A => A, B => B, C => C, D => D, S => S, Y => Y_behav);

  stimuli : process

    variable errors : natural := 0;
    variable exp    : std_logic_vector(N-1 downto 0);

    -- apply inputs, wait, compare both outputs with the expected value.
    -- NB: the expected value is computed from the PARAMETERS, not from the
    -- signals A..D: a signal assigned with <= only takes its new value
    -- after the next wait, so reading A here would give the OLD value.
    procedure check(va, vb, vc, vd : in std_logic_vector(N-1 downto 0);
                    sel            : in std_logic_vector(1 downto 0)) is
    begin
      case sel is
        when "00"   => exp := va;
        when "01"   => exp := vb;
        when "10"   => exp := vc;
        when others => exp := vd;
      end case;
      A <= va;  B <= vb;  C <= vc;  D <= vd;
      S          <= sel;
      Y_expected <= exp;
      wait for 10 ns;

      if Y_struct /= exp then
        report "STRUCT mismatch: S=" & to_str(sel) &
               " got " & to_str(Y_struct) & " expected " & to_str(exp)
          severity error;
        errors := errors + 1;
      end if;
      if Y_behav /= exp then
        report "BEHAV mismatch: S=" & to_str(sel) &
               " got " & to_str(Y_behav) & " expected " & to_str(exp)
          severity error;
        errors := errors + 1;
      end if;
    end procedure;

    type vec_array is array (natural range <>) of std_logic_vector(N-1 downto 0);
    -- 2) distinct patterns: each row is (A, B, C, D)
    constant PATTERNS : vec_array := (
      x"A5", x"5A", x"3C", x"C3",
      x"01", x"02", x"04", x"80",
      x"FF", x"00", x"F0", x"0F",
      x"12", x"34", x"56", x"78"
    );

    variable k              : unsigned(3 downto 0);
    variable va, vb, vc, vd : std_logic_vector(N-1 downto 0);

  begin

    -- 1) exhaustive per bit-slice: 16 data combinations x 4 selects
    for i in 0 to 15 loop
      k  := to_unsigned(i, 4);
      va := (others => k(0));
      vb := (others => k(1));
      vc := (others => k(2));
      vd := (others => k(3));
      for s_int in 0 to 3 loop
        check(va, vb, vc, vd, std_logic_vector(to_unsigned(s_int, 2)));
      end loop;
    end loop;

    -- 2) distinct patterns
    for p in 0 to PATTERNS'length/4 - 1 loop
      for s_int in 0 to 3 loop
        check(PATTERNS(4*p), PATTERNS(4*p + 1), PATTERNS(4*p + 2), PATTERNS(4*p + 3),
              std_logic_vector(to_unsigned(s_int, 2)));
      end loop;
    end loop;

    if errors = 0 then
      report "TEST PASSED: struct and behav match the expected output in all cases"
        severity note;
    else
      report "TEST FAILED: " & integer'image(errors) & " errors" severity error;
    end if;

    wait;  -- end of simulation
  end process;

end sim;
