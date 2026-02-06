library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_comparator_1bit is
end tb_comparator_1bit;

architecture Behavioral of tb_comparator_1bit is
    -- Component declaration
    component comparator_1bit
        Port (
            A     : in  STD_LOGIC;
            B     : in  STD_LOGIC;
            A_gt_B : out STD_LOGIC;
            A_eq_B : out STD_LOGIC;
            A_lt_B : out STD_LOGIC
        );
    end component;

    -- Testbench signals
    signal A_tb, B_tb : STD_LOGIC := '0';
    signal A_gt_B_tb, A_eq_B_tb, A_lt_B_tb : STD_LOGIC;
begin
    -- Instantiate the Unit Under Test (UUT)
    uut: comparator_1bit
        port map (
            A      => A_tb,
            B      => B_tb,
            A_gt_B => A_gt_B_tb,
            A_eq_B => A_eq_B_tb,
            A_lt_B => A_lt_B_tb
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Test all input combinations
        A_tb <= '0'; B_tb <= '0'; wait for 10 ns; -- Equal
        A_tb <= '0'; B_tb <= '1'; wait for 10 ns; -- A < B
        A_tb <= '1'; B_tb <= '0'; wait for 10 ns; -- A > B
        A_tb <= '1'; B_tb <= '1'; wait for 10 ns; -- Equal

        -- End simulation
        wait;
    end process;
end Behavioral;