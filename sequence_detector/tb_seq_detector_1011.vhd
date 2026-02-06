library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_seq_detector_1011 is
end tb_seq_detector_1011;

architecture sim of tb_seq_detector_1011 is
    signal clk, reset, din, dout : STD_LOGIC := '0';
    constant clk_period : time := 10 ns;
begin
    uut: entity work.seq_detector_1011
        port map (
            clk   => clk,
            reset => reset,
            din   => din,
            dout  => dout
        );

    -- Clock generation
    clk_process: process
    begin
        while now < 200 ns loop
            clk <= '0'; wait for clk_period/2;
            clk <= '1'; wait for clk_period/2;
        end loop;
        wait;
    end process;

    -- Stimulus
    stim_proc: process
    begin
        -- Reset
        reset <= '1'; wait for 15 ns;
        reset <= '0'; wait for 10 ns;

        -- Input sequence: 1011 should trigger dout = '1'
        din <= '1'; wait for 10 ns;
        din <= '0'; wait for 10 ns;
        din <= '1'; wait for 10 ns;
        din <= '1'; wait for 10 ns; -- dout should go high here

        -- Another sequence with overlap: 1011011
        din <= '0'; wait for 10 ns;
        din <= '1'; wait for 10 ns;
        din <= '1'; wait for 10 ns; -- second detection

        wait;
    end process;
end sim;