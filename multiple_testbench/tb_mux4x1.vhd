library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mux4x1 is
end tb_mux4x1;

architecture sim of tb_mux4x1 is
    signal a, b, c, d : STD_LOGIC := '0';
    signal sel : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal y   : STD_LOGIC;
begin
    uut: entity work.mux4x1
        port map (
            a   => a,
            b   => b,
            c   => c,
            d   => d,
            sel => sel,
            y   => y
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Test case 1: select A
        a <= '1'; b <= '0'; c <= '0'; d <= '0';
        sel <= "00";
        wait for 20 ns;

        -- Test case 2: select B
        a <= '0'; b <= '1'; c <= '0'; d <= '0';
        sel <= "01";
        wait for 20 ns;

        -- Test case 3: select C
        a <= '0'; b <= '0'; c <= '1'; d <= '0';
        sel <= "10";
        wait for 20 ns;

        -- Test case 4: select D
        a <= '0'; b <= '0'; c <= '0'; d <= '1';
        sel <= "11";
        wait for 20 ns;

        -- Test case 5: mixed inputs
        a <= '1'; b <= '1'; c <= '0'; d <= '0';
        sel <= "00"; wait for 20 ns;
        sel <= "01"; wait for 20 ns;
        sel <= "10"; wait for 20 ns;
        sel <= "11"; wait for 20 ns;

        wait;
    end process;
end sim;