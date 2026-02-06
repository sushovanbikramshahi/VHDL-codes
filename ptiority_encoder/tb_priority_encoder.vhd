library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_priority_encoder is
end tb_priority_encoder;

architecture sim of tb_priority_encoder is
    signal I     : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal Y     : STD_LOGIC_VECTOR(1 downto 0);
    signal valid : STD_LOGIC;
begin
    uut: entity work.priority_encoder
        port map (
            I     => I,
            Y     => Y,
            valid => valid
        );

    stim_proc: process
    begin
        I <= "0000"; wait for 10 ns; -- No input
        I <= "0001"; wait for 10 ns; -- Input 0
        I <= "0010"; wait for 10 ns; -- Input 1
        I <= "0100"; wait for 10 ns; -- Input 2
        I <= "1000"; wait for 10 ns; -- Input 3 (highest priority)
        I <= "1010"; wait for 10 ns; -- Multiple active, should pick I(3)
        wait;
    end process;
end sim;