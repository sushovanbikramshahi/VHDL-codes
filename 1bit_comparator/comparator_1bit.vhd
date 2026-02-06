library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comparator_1bit is
    Port (
        A     : in  STD_LOGIC;  -- First input bit
        B     : in  STD_LOGIC;  -- Second input bit
        A_gt_B : out STD_LOGIC; -- A greater than B
        A_eq_B : out STD_LOGIC; -- A equal to B
        A_lt_B : out STD_LOGIC  -- A less than B
    );
end comparator_1bit;

architecture Behavioral of comparator_1bit is
begin
    A_gt_B <= '1' when (A = '1' and B = '0') else '0';
    A_eq_B <= '1' when (A = B) else '0';
    A_lt_B <= '1' when (A = '0' and B = '1') else '0';
end Behavioral;