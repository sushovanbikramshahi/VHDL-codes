library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_half_adder is
end tb_half_adder;

architecture Behavioral of tb_half_adder is
    -- Component declaration
    component half_adder
        Port (
            A     : in  STD_LOGIC;
            B     : in  STD_LOGIC;
            Sum   : out STD_LOGIC;
            Carry : out STD_LOGIC
        );
    end component;

    -- Testbench signals
    signal A_tb, B_tb : STD_LOGIC := '0';
    signal Sum_tb, Carry_tb : STD_LOGIC;
begin
    -- Instantiate the Unit Under Test (UUT)
    uut: half_adder
        port map (
            A     => A_tb,
            B     => B_tb,
            Sum   => Sum_tb,
            Carry => Carry_tb
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Test all input combinations
        A_tb <= '0'; B_tb <= '0'; wait for 10 ns; -- 0 + 0
        A_tb <= '0'; B_tb <= '1'; wait for 10 ns; -- 0 + 1
        A_tb <= '1'; B_tb <= '0'; wait for 10 ns; -- 1 + 0
        A_tb <= '1'; B_tb <= '1'; wait for 10 ns; -- 1 + 1

        -- End simulation
        wait;
    end process;
end Behavioral;
