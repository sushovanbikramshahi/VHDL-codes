library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_comp3bit is
end tb_comp3bit;

architecture sim of tb_comp3bit is
    signal a, b : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal eq, gt, lt : STD_LOGIC;
begin
    uut: entity work.comp3bit
        port map (
            a  => a,
            b  => b,
            eq => eq,
            gt => gt,
            lt => lt
        );

    stim_proc: process
    begin
        -- Case 1: Equal
        a <= "101"; b <= "101"; wait for 10 ns;

        -- Case 2: Greater
        a <= "110"; b <= "101"; wait for 10 ns;

        -- Case 3: Less
        a <= "011"; b <= "100"; wait for 10 ns;

        -- Case 4: Another Equal
        a <= "000"; b <= "000"; wait for 10 ns;

        wait;
    end process;
end sim;