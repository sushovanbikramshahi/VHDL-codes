library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity seq_detector_1011 is
    Port (
        clk   : in  STD_LOGIC;
        reset : in  STD_LOGIC;
        din   : in  STD_LOGIC;   -- serial input
        dout  : out STD_LOGIC    -- output high when "1011" detected
    );
end seq_detector_1011;

architecture Easy of seq_detector_1011 is
    type state_type is (S0, S1, S2, S3, S4);
    signal state : state_type := S0;
begin
    process(clk, reset)
    begin
        if reset = '1' then
            state <= S0;
        elsif rising_edge(clk) then
            case state is
                when S0 => -- initial
                    if din = '1' then state <= S1; else state <= S0; end if;
                when S1 => -- got "1"
                    if din = '0' then state <= S2; else state <= S1; end if;
                when S2 => -- got "10"
                    if din = '1' then state <= S3; else state <= S0; end if;
                when S3 => -- got "101"
                    if din = '1' then state <= S4; else state <= S2; end if;
                when S4 => -- got "1011"
                    if din = '1' then state <= S1; else state <= S2; end if;
            end case;
        end if;
    end process;

    -- Output logic (Moore: depends only on state)
    dout <= '1' when state = S4 else '0';
end Easy;