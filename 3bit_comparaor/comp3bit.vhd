library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity comp3bit is
    Port (
        a : in  STD_LOGIC_VECTOR(2 downto 0);
        b : in  STD_LOGIC_VECTOR(2 downto 0);
        eq : out STD_LOGIC;
        gt : out STD_LOGIC;
        lt : out STD_LOGIC
    );
end comp3bit;

architecture Structural of comp3bit is
    component comp1bit
        Port (
            a : in  STD_LOGIC;
            b : in  STD_LOGIC;
            eq : out STD_LOGIC;
            gt : out STD_LOGIC;
            lt : out STD_LOGIC
        );
    end component;

    signal eq_bits : STD_LOGIC_VECTOR(2 downto 0);
    signal gt_bits : STD_LOGIC_VECTOR(2 downto 0);
    signal lt_bits : STD_LOGIC_VECTOR(2 downto 0);
begin
    -- Compare each bit
    C0: comp1bit port map (a(0), b(0), eq_bits(0), gt_bits(0), lt_bits(0));
    C1: comp1bit port map (a(1), b(1), eq_bits(1), gt_bits(1), lt_bits(1));
    C2: comp1bit port map (a(2), b(2), eq_bits(2), gt_bits(2), lt_bits(2));

    -- Combine results (priority: MSB > middle > LSB)
    process(a, b, eq_bits, gt_bits, lt_bits)
    begin
        if a = b then
            eq <= '1'; gt <= '0'; lt <= '0';
        elsif unsigned(a) > unsigned(b) then
            eq <= '0'; gt <= '1'; lt <= '0';
        else
            eq <= '0'; gt <= '0'; lt <= '1';
        end if;
    end process;
end Structural;