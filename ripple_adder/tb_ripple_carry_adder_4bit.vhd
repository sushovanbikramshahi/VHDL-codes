library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_ripple_carry_adder_4bit is
end tb_ripple_carry_adder_4bit;

architecture Behavioral of tb_ripple_carry_adder_4bit is
    component ripple_carry_adder_4bit
        Port (
            A    : in  STD_LOGIC_VECTOR(3 downto 0);
            B    : in  STD_LOGIC_VECTOR(3 downto 0);
            Cin  : in  STD_LOGIC;
            Sum  : out STD_LOGIC_VECTOR(3 downto 0);
            Cout : out STD_LOGIC
        );
    end component;

    signal A_tb, B_tb : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal Cin_tb     : STD_LOGIC := '0';
    signal Sum_tb     : STD_LOGIC_VECTOR(3 downto 0);
    signal Cout_tb    : STD_LOGIC;
begin
    uut: ripple_carry_adder_4bit
        port map (
            A    => A_tb,
            B    => B_tb,
            Cin  => Cin_tb,
            Sum  => Sum_tb,
            Cout => Cout_tb
        );

    stim_proc: process
    begin
        A_tb <= "0001"; B_tb <= "0010"; Cin_tb <= '0'; wait for 10 ns;
        A_tb <= "0101"; B_tb <= "0011"; Cin_tb <= '0'; wait for 10 ns;
        A_tb <= "1111"; B_tb <= "0001"; Cin_tb <= '0'; wait for 10 ns;
        A_tb <= "1010"; B_tb <= "0101"; Cin_tb <= '1'; wait for 10 ns;

        assert false report "Simulation finished" severity failure;
    end process;
end Behavioral;