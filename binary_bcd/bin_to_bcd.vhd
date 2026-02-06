library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity bin_to_bcd is
    Port (
        bin   : in  STD_LOGIC_VECTOR(7 downto 0);   -- 8-bit binary input
        bcd2  : out STD_LOGIC_VECTOR(3 downto 0);   -- Hundreds
        bcd1  : out STD_LOGIC_VECTOR(3 downto 0);   -- Tens
        bcd0  : out STD_LOGIC_VECTOR(3 downto 0)    -- Ones
    );
end bin_to_bcd;

architecture Easy of bin_to_bcd is
begin
    process(bin)
        variable num : integer;
    begin
        -- Convert binary input to integer
        num := to_integer(unsigned(bin));

        -- Extract BCD digits using division and modulo
        bcd2 <= std_logic_vector(to_unsigned(num / 100, 4)); -- Hundreds
        bcd1 <= std_logic_vector(to_unsigned((num / 10) mod 10, 4)); -- Tens
        bcd0 <= std_logic_vector(to_unsigned(num mod 10, 4)); -- Ones
    end process;
end Easy;