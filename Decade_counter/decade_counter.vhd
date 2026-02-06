library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity decade_counter is
    Port (
        clk   : in  STD_LOGIC;                       -- Clock input
        reset : in  STD_LOGIC;                       -- Asynchronous reset
        q     : out STD_LOGIC_VECTOR(3 downto 0)     -- 4-bit output
    );
end decade_counter;

architecture Behavioral of decade_counter is
    signal count : unsigned(3 downto 0) := (others => '0');
begin
    process(clk, reset)
    begin
        if reset = '1' then
            count <= (others => '0');
        elsif rising_edge(clk) then
            if count = "1001" then   -- decimal 9
                count <= (others => '0');
            else
                count <= count + 1;
            end if;
        end if;
    end process;

    q <= std_logic_vector(count);
end Behavioral;