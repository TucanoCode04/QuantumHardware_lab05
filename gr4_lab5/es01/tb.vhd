--------------------------------------------------------------------------------
-- File    : tb.vhd
-- Purpose : TESTBENCH (entity tb_mux_4to1) for the 8-bit 4-to-1
--           multiplexer, structural AND behavioural version.
--
-- A testbench is a VHDL file that is only used in SIMULATION (it is not
-- synthesised on hardware). It:
--   1. instantiates the circuits under test, called DUT / UUT
--      (Device / Unit Under Test);
--   2. generates input stimuli;
--   3. checks the outputs and reports errors automatically.
--
-- A testbench has NO ports: it is a closed "virtual laboratory".
--
-- Instances:
--   uut1 = behavioural mux
--   uut2 = structural mux   (inside it you can look at the first stage:
--                            add wave sim:/tb_mux_4to1/uut2/U1 )
--
-- Compile order (QuestaSim) -- or just: source launch_file.tlc
--   vcom mux2to1_1bit.vhd
--   vcom mux2to1_nbit.vhd
--   vcom mux4to1_struct.vhd
--   vcom mux4to1_behav.vhd
--   vcom tb.vhd
--   vsim work.tb_mux_4to1 -voptargs=+acc
--   add wave *
--   run 330us
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

use ieee.numeric_std.all;

-- Empty entity: a testbench has no inputs or outputs.
entity tb_mux_4to1 is
end entity tb_mux_4to1;

architecture sim of tb_mux_4to1 is

    ----------------------------------------------------------------------------
    -- Components to test (declared like in any structural design)
    ----------------------------------------------------------------------------
    component mux4to1_behav is
        port (
            A, B, C, D : in  std_logic_vector(7 downto 0);
            S : in  std_logic_vector(1 downto 0);
            Y       : out std_logic_vector(7 downto 0)
        );
    end component;

    component mux4to1_struct is
        port (
            A, B, C, D : in  std_logic_vector(7 downto 0);
            S : in  std_logic_vector(1 downto 0);
            Y       : out std_logic_vector(7 downto 0)
        );
    end component;

    ----------------------------------------------------------------------------
    -- Signals that connect the testbench to the DUTs
    -- (initial values avoid the 'U' = uninitialised state at time 0)
    ----------------------------------------------------------------------------
    signal A_s       : std_logic_vector(7 downto 0) := (others => '0');  -- stimulus: data input A
    signal B_s       : std_logic_vector(7 downto 0) := (others => '0');  -- stimulus: data input B
    signal C_s       : std_logic_vector(7 downto 0) := (others => '0');  -- stimulus: data input C
    signal D_s       : std_logic_vector(7 downto 0) := (others => '0');  -- stimulus: data input D
    signal S_s       : std_logic_vector(1 downto 0) := (others => '0');  -- stimulus: select
    signal Y_behav   : std_logic_vector(7 downto 0);         -- output of the behavioural mux
    signal Y_struct  : std_logic_vector(7 downto 0);         -- output of the structural mux

begin

    ----------------------------------------------------------------------------
    -- DUT instantiations
    ----------------------------------------------------------------------------
    uut1 : mux4to1_behav
        port map (A => A_s, B => B_s, C => C_s, D => D_s, S => S_s, Y => Y_behav);

    uut2 : mux4to1_struct
        port map (A => A_s, B => B_s, C => C_s, D => D_s, S => S_s, Y => Y_struct);

    ----------------------------------------------------------------------------
    -- Stimulus process
    --
    -- Inside a process we can use "wait for" to let simulated time pass
    -- (allowed ONLY in simulation, never in synthesisable code).
    -- Trying every value of four 8-bit inputs + S would be 2^34 cases: too many. Instead each of
    -- A, B, C, D runs over the 8 PATTERNS below, for every S:
    --   8 x 8 x 8 x 8 x 4 = 16384 cases, 20 ns each = 327.68 us.
    -- Every bit is 0 in some pattern and 1 in another, so each bit-slice of
    -- the mux sees all its (A,B,C,D,S) combinations; and the patterns are
    -- all different, so crossed wires between bits/inputs are caught too.
    ----------------------------------------------------------------------------
    stimulus : process
        type pattern_array is array (0 to 7) of std_logic_vector(7 downto 0);
        constant PATTERNS : pattern_array :=
            (x"00", x"FF", x"AA", x"55", x"0F", x"F0", x"3C", x"C3");

        variable expected : std_logic_vector(7 downto 0);   -- the value we expect on the output
        variable errors   : natural := 0;                    -- number of mismatches found
    begin

        for s_i in 0 to 3 loop                    -- S = 0, 1, 2, 3
            for b_i in 0 to 7 loop                -- B = each pattern
                for a_i in 0 to 7 loop            -- A = each pattern
                    for c_i in 0 to 7 loop        -- C = each pattern
                        for d_i in 0 to 7 loop    -- D = each pattern

                            -- Set the inputs of the DUTs.
                            A_s <= PATTERNS(a_i);
                            B_s <= PATTERNS(b_i);
                            C_s <= PATTERNS(c_i);
                            D_s <= PATTERNS(d_i);
                            S_s <= std_logic_vector(to_unsigned(s_i, S_s'length));
                        -- Expected result, straight from the definition of a mux.
                            wait for 10 ns;
                            case s_i is
                                when 0 => expected := A_s;
                                when 1 => expected := B_s;
                                when 2 => expected := C_s;
                                when 3 => expected := D_s;
                                when others => expected := (others => 'X');
                            end case;
                        -- Let the circuits react (10 ns of simulated time).
                        wait for 10 ns;

                        -- ASSERT: if the condition is FALSE, the message is printed.
                        assert (Y_behav = expected)
                            report "ERROR: behavioural mux output is wrong"
                            severity error;

                        assert (Y_struct = expected)
                            report "ERROR: structural mux output is wrong"
                            severity error;

                        if Y_behav /= expected or Y_struct /= expected then
                            errors := errors + 1;
                        end if;
                        end loop;
                    end loop;
                end loop;
            end loop;
        end loop;

        if errors = 0 then
            report "TEST PASSED: all 16384 cases correct for both muxes"
                severity note;
        else
            report "TEST FAILED: " & integer'image(errors) & " wrong cases"
                severity error;
        end if;

        -- Stop the process forever. Without this, the process would restart
        -- from the top and keep going.
        wait;
    end process stimulus;

end architecture sim;
