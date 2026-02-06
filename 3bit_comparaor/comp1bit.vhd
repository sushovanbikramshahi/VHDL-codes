library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comp1bit is
    Port (
        a : in  STD_LOGIC;
        b : in  STD_LOGIC;
        eq : out STD_LOGIC;
        gt : out STD_LOGIC;
        lt : out STD_LOGIC
    );
end comp1bit;

architecture Behavioral of comp1bit is
begin
    eq <= '1' when (a = b) else '0';
    gt <= '1' when (a = '1' and b = '0') else '0';
    lt <= '1' when (a = '0' and b = '1') else '0';
end Behavioral;