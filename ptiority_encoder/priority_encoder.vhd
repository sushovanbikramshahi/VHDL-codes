library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity priority_encoder is
    Port (
        I     : in  STD_LOGIC_VECTOR(3 downto 0);  -- Inputs
        Y     : out STD_LOGIC_VECTOR(1 downto 0);  -- Encoded output
        valid : out STD_LOGIC                      -- High if any input is active
    );
end priority_encoder;

architecture Easy of priority_encoder is
begin
    process(I)
    begin
        if I(3) = '1' then           -- Highest priority
            Y <= "11"; valid <= '1';
        elsif I(2) = '1' then
            Y <= "10"; valid <= '1';
        elsif I(1) = '1' then
            Y <= "01"; valid <= '1';
        elsif I(0) = '1' then        -- Lowest priority
            Y <= "00"; valid <= '1';
        else
            Y <= "00"; valid <= '0'; -- No input active
        end if;
    end process;
end Easy;