library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_decoder_2to4 is
end tb_decoder_2to4;

architecture Behavioral of tb_decoder_2to4 is
    -- Component declaration
    component decoder_2to4
        Port (
            A : in  STD_LOGIC_VECTOR(1 downto 0);
            Y : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    -- Testbench signals
    signal A_tb : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal Y_tb : STD_LOGIC_VECTOR(3 downto 0);
begin
    -- Instantiate the Unit Under Test (UUT)
    uut: decoder_2to4
        port map (
            A => A_tb,
            Y => Y_tb
        );

    -- Stimulus process with limited runtime
    stim_proc: process
    begin
        -- Test all input combinations
        A_tb <= "00"; wait for 10 ns;
        A_tb <= "01"; wait for 10 ns;
        A_tb <= "10"; wait for 10 ns;
        A_tb <= "11"; wait for 10 ns;

       wait;
    end process;
end Behavioral;