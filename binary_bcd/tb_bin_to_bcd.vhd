library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_bin_to_bcd is
end tb_bin_to_bcd;

architecture sim of tb_bin_to_bcd is
    signal bin   : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal bcd2  : STD_LOGIC_VECTOR(3 downto 0);
    signal bcd1  : STD_LOGIC_VECTOR(3 downto 0);
    signal bcd0  : STD_LOGIC_VECTOR(3 downto 0);
begin
    uut: entity work.bin_to_bcd
        port map (
            bin  => bin,
            bcd2 => bcd2,
            bcd1 => bcd1,
            bcd0 => bcd0
        );

    stim_proc: process
    begin
        bin <= "00001010"; wait for 10 ns; -- 10 → BCD = 0 1 0
        bin <= "00111111"; wait for 10 ns; -- 63 → BCD = 0 6 3
        bin <= "01100100"; wait for 10 ns; -- 100 → BCD = 1 0 0
        bin <= "11111111"; wait for 10 ns; -- 255 → BCD = 2 5 5
        wait;
    end process;
end sim;