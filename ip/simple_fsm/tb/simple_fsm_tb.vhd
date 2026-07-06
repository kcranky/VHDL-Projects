LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

LIBRARY vunit_lib;
CONTEXT vunit_lib.vunit_context;

ENTITY simple_fsm_tb IS
    GENERIC (runner_cfg : STRING := runner_cfg_default);
END ENTITY;

ARCHITECTURE tb OF simple_fsm_tb IS
    SIGNAL PERIOD : TIME := 10 ns;

    SIGNAL clk : STD_LOGIC := '0';
    SIGNAL rst : STD_LOGIC := '1';
BEGIN

    --instantiate the DUT
    dut : ENTITY work.simple_fsm
        PORT MAP(
            clk => clk,
            rst => rst
        );

    clk_process : PROCESS
    BEGIN
        clk <= NOT clk;
        WAIT FOR PERIOD /2;
    END PROCESS;

    test_runner : PROCESS
    BEGIN
        test_runner_setup(runner, runner_cfg);
        WHILE test_suite LOOP
            IF run("simple") THEN
                WAIT FOR 2 ns;
                rst <= '0';
                WAIT FOR 200 ns;
            END IF;
        END LOOP;
        test_runner_cleanup(runner);
    END PROCESS;

END ARCHITECTURE tb;