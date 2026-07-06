LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.ALL;

ENTITY simple_fsm IS
    PORT (
        clk : IN STD_LOGIC;
        rst : IN STD_LOGIC
    );
END ENTITY;

ARCHITECTURE behav OF simple_fsm IS
    TYPE state_type IS (IDLE, STATE1, STATE2);
    SIGNAL current_state : state_type;

BEGIN

    PROCESS (clk, rst)
    BEGIN
        IF rst = '1' THEN
            current_state <= IDLE;
        ELSIF rising_edge(clk) THEN
            CASE current_state IS
                WHEN IDLE =>
                    current_state <= STATE1;
                WHEN STATE1 =>
                    current_state <= STATE2;
                WHEN STATE2 =>
                    current_state <= STATE1;
            END CASE;
        END IF;
    END PROCESS;

END ARCHITECTURE behav;