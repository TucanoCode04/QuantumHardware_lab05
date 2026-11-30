--------------------------------------------------------------------------------
-- File    : tb.vhd
-- Purpose : TESTBENCH (entity tb_mux_2to1) for the 2-to-1 multiplexer,
--           structural AND behavioural version.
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
--   uut2 = structural mux   (inside it you can look at the wire "not_S":
--                            add wave sim:/tb_mux_2to1/uut2/not_S )
--
-- Compile order (QuestaSim):
--   vcom mux2to1_structural.vhd
--   vcom mux2to1_behavioural.vhd
--   vcom tb.vhd
--   vsim work.tb_mux_2to1 -voptargs=+acc
--   add wave *
--   run 100ns
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

-- Empty entity: a testbench has no inputs or outputs.
entity tb_mux_2to1 is
end entity tb_mux_2to1;

architecture sim of tb_mux_2to1 is

    ----------------------------------------------------------------------------
    -- Components to test (declared like in any structural design)
    ----------------------------------------------------------------------------
    component mux_2to1_behavioural is
        port (
            A, B, S : in  std_logic;
            Y       : out std_logic
        );
    end component;

    component mux_2to1_structural is
        port (
            A, B, S : in  std_logic;
            Y       : out std_logic
        );
    end component;

    ----------------------------------------------------------------------------
    -- Signals that connect the testbench to the DUTs
    -- (initial values avoid the 'U' = uninitialised state at time 0)
    ----------------------------------------------------------------------------
    signal A_s       : std_logic := '0';  -- stimulus: data input A
    signal B_s       : std_logic := '0';  -- stimulus: data input B
    signal S_s       : std_logic := '0';  -- stimulus: select
    signal Y_behav   : std_logic;         -- output of the behavioural mux
    signal Y_struct  : std_logic;         -- output of the structural mux

begin

    ----------------------------------------------------------------------------
    -- DUT instantiations
    ----------------------------------------------------------------------------
    uut1 : mux_2to1_behavioural
        port map (A => A_s, B => B_s, S => S_s, Y => Y_behav);

    uut2 : mux_2to1_structural
        port map (A => A_s, B => B_s, S => S_s, Y => Y_struct);

    ----------------------------------------------------------------------------
    -- Stimulus process
    --
    -- Inside a process we can use "wait for" to let simulated time pass
    -- (allowed ONLY in simulation, never in synthesisable code).
    -- We test ALL 8 combinations of (S, B, A): an "exhaustive test".
    -- Total time: 8 x 10 ns = 80 ns, so "run 100ns" is enough.
    ----------------------------------------------------------------------------
    stimulus : process
        variable expected : std_logic;   -- the value we expect on the output
    begin

        for s_i in 0 to 1 loop            -- S = 0, 1
            for b_i in 0 to 1 loop        -- B = 0, 1
                for a_i in 0 to 1 loop    -- A = 0, 1

                    -- Convert the loop integers 0/1 to std_logic.
                    if s_i = 1 then S_s <= '1'; else S_s <= '0'; end if;
                    if b_i = 1 then B_s <= '1'; else B_s <= '0'; end if;
                    if a_i = 1 then A_s <= '1'; else A_s <= '0'; end if;

                    -- Expected result, straight from the definition of a mux.
                    if s_i = 0 then
                        if a_i = 1 then expected := '1'; else expected := '0'; end if;
                    else
                        if b_i = 1 then expected := '1'; else expected := '0'; end if;
                    end if;

                    -- Let the circuits react (10 ns of simulated time).
                    wait for 10 ns;

                    -- ASSERT: if the condition is FALSE, the message is printed.
                    assert (Y_behav = expected)
                        report "ERROR: behavioural mux output is wrong"
                        severity error;

                    assert (Y_struct = expected)
                        report "ERROR: structural mux output is wrong"
                        severity error;

                end loop;
            end loop;
        end loop;

        report "Simulation finished: all 8 input combinations tested."
            severity note;

        -- Stop the process forever. Without this, the process would restart
        -- from the top and keep going.
        wait;
    end process stimulus;

end architecture sim;
