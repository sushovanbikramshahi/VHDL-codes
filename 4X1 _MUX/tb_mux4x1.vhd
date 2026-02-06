library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mux4x1 is
end tb_mux4x1;

architecture structural of tb_mux4x1 is
  

-- Uncomment this if you want to test the structural version instead
     component mux4x1_structural
       Port (
           D   : in  STD_LOGIC_VECTOR(3 downto 0);
          sel : in  STD_LOGIC_VECTOR(1 downto 0);
            Y   : out STD_LOGIC
       );
    end component;

    -- Testbench signals
    signal D_tb   : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal sel_tb : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal Y_tb   : STD_LOGIC;
begin
    -- Instantiate the unit under test (UUT)
    uut: mux4x1_structural
        port map (
            D   => D_tb,
            sel => sel_tb,
            Y   => Y_tb
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Test D0
        D_tb <= "0001"; sel_tb <= "00"; wait for 10 ns;
        -- Test D1
        D_tb <= "0010"; sel_tb <= "01"; wait for 10 ns;
        -- Test D2
        D_tb <= "0100"; sel_tb <= "10"; wait for 10 ns;
        -- Test D3
        D_tb <= "1000"; sel_tb <= "11"; wait for 10 ns;

        -- End simulation
        wait;
    end process;
end Structural;
