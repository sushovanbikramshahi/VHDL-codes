library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decoder_2to4 is
    Port (
        A : in  STD_LOGIC_VECTOR(1 downto 0); -- 2-bit input
        Y : out STD_LOGIC_VECTOR(3 downto 0)  -- 4 outputs
    );
end decoder_2to4;

architecture Behavioral of decoder_2to4 is
begin
    process(A)
    begin
        case A is
            when "00" => Y <= "0001"; -- Output Y0 active
            when "01" => Y <= "0010"; -- Output Y1 active
            when "10" => Y <= "0100"; -- Output Y2 active
            when "11" => Y <= "1000"; -- Output Y3 active
            when others => Y <= "0000"; -- Default
        end case;
    end process;
end Behavioral;