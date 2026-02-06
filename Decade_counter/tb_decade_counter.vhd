library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_decade_counter is
end tb_decade_counter;

architecture Behavioral of tb_decade_counter is
    -- Component declaration
    component decade_counter
        Port (
            clk   : in  STD_LOGIC;
            reset : in  STD_LOGIC;
            q     : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    -- Testbench signals
    signal clk_tb   : STD_LOGIC := '0';
    signal reset_tb : STD_LOGIC := '0';
    signal q_tb     : STD_LOGIC_VECTOR(3 downto 0);

    constant clk_period : time := 10 ns;
begin
    -- Instantiate the Unit Under Test (UUT)
    uut: decade_counter
        port map (
            clk   => clk_tb,
            reset => reset_tb,
            q     => q_tb
        );

    -- Clock generation (runs indefinitely)
    clk_process: process
    begin
        while true loop
            clk_tb <= '0';
            wait for clk_period/2;
            clk_tb <= '1';
            wait for clk_period/2;
        end loop;
    end process;

    -- Stimulus process with limited runtime
    stim_proc: process
    begin
        -- Apply reset
        reset_tb <= '1';
        wait for 20 ns;
        reset_tb <= '0';

        -- Let the counter run for 200 ns
        wait for 200 ns;

        -- Apply reset again
        reset_tb <= '1';
        wait for 20 ns;
        reset_tb <= '0';

        -- Run for another 200 ns
        wait for 200 ns;

        -- Stop simulation after 440 ns total
        assert false report "Simulation finished" severity failure;
    end process;
end Behavioral;


