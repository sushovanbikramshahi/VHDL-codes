library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity universal_shift_reg is
    Port (
        clk    : in  STD_LOGIC;
        rst    : in  STD_LOGIC;
        mode   : in  STD_LOGIC_VECTOR(1 downto 0); -- control: 00=hold, 01=shift right, 10=shift left, 11=parallel load
        din_l  : in  STD_LOGIC;                    -- serial input for left shift
        din_r  : in  STD_LOGIC;                    -- serial input for right shift
        pdata  : in  STD_LOGIC_VECTOR(3 downto 0); -- parallel input
        q      : out STD_LOGIC_VECTOR(3 downto 0)  -- register output
    );
end universal_shift_reg;

architecture Behavioral of universal_shift_reg is
    signal reg : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
begin
    process(clk, rst)
    begin
        if rst = '1' then
            reg <= (others => '0');
        elsif rising_edge(clk) then
            case mode is
                when "00" =>  -- Hold
                    reg <= reg;

                when "01" =>  -- Shift Right
                    reg <= din_r & reg(3 downto 1);

                when "10" =>  -- Shift Left
                    reg <= reg(2 downto 0) & din_l;

                when "11" =>  -- Parallel Load
                    reg <= pdata;

                when others =>
                    reg <= reg;
            end case;
        end if;
    end process;

    q <= reg;
end Behavioral;