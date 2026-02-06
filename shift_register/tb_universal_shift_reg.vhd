library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_universal_shift_reg is
end tb_universal_shift_reg;

architecture sim of tb_universal_shift_reg is
    signal clk, rst : STD_LOGIC := '0';
    signal mode     : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal din_l, din_r : STD_LOGIC := '0';
    signal pdata    : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal q        : STD_LOGIC_VECTOR(3 downto 0);

    component universal_shift_reg
        Port (
            clk    : in  STD_LOGIC;
            rst    : in  STD_LOGIC;
            mode   : in  STD_LOGIC_VECTOR(1 downto 0);
            din_l  : in  STD_LOGIC;
            din_r  : in  STD_LOGIC;
            pdata  : in  STD_LOGIC_VECTOR(3 downto 0);
            q      : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

begin
    uut: universal_shift_reg
        port map (
            clk   => clk,
            rst   => rst,
            mode  => mode,
            din_l => din_l,
            din_r => din_r,
            pdata => pdata,
            q     => q
        );

    -- Clock generation
    clk_process : process
    begin
        while true loop
            clk <= '0'; wait for 10 ns;
            clk <= '1'; wait for 10 ns;
        end loop;
    end process;

    -- Stimulus
    stim_proc: process
    begin
        -- Reset
        rst <= '1'; wait for 20 ns;
        rst <= '0';

        -- Parallel load 1010
        pdata <= "1010"; mode <= "11"; wait for 20 ns;

        -- Hold
        mode <= "00"; wait for 20 ns;

        -- Shift right with din_r=1
        mode <= "01"; din_r <= '1'; wait for 20 ns;
        din_r <= '0'; wait for 20 ns;

        -- Shift left with din_l=1
        mode <= "10"; din_l <= '1'; wait for 20 ns;
        din_l <= '0'; wait for 20 ns;

        wait;
    end process;
end sim;