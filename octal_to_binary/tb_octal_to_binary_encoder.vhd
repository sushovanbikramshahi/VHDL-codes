library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_octal_to_binary_encoder is
end tb_octal_to_binary_encoder;

architecture Behavioral of tb_octal_to_binary_encoder is
    -- Component declaration
    component octal_to_binary_encoder
        Port (
            D : in  STD_LOGIC_VECTOR(7 downto 0);
            Y : out STD_LOGIC_VECTOR(2 downto 0)
        );
    end component;

    -- Testbench signals
    signal D_tb : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal Y_tb : STD_LOGIC_VECTOR(2 downto 0);

begin
    -- Instantiate the encoder
    uut: octal_to_binary_encoder
        port map (
            D => D_tb,
            Y => Y_tb
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Test each input one by one
        D_tb <= "00000001"; wait for 10 ns; -- D0 -> 000
        D_tb <= "00000010"; wait for 10 ns; -- D1 -> 001
        D_tb <= "00000100"; wait for 10 ns; -- D2 -> 010
        D_tb <= "00001000"; wait for 10 ns; -- D3 -> 011
        D_tb <= "00010000"; wait for 10 ns; -- D4 -> 100
        D_tb <= "00100000"; wait for 10 ns; -- D5 -> 101
        D_tb <= "01000000"; wait for 10 ns; -- D6 -> 110
        D_tb <= "10000000"; wait for 10 ns; -- D7 -> 111

        -- Invalid case (multiple inputs high)
        D_tb <= "00000110"; wait for 10 ns; -- should output "XXX"

        -- End simulation
        wait;
    end process;
end Behavioral;
