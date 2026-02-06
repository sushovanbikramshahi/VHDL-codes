library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ripple_carry_adder_4bit is
    Port (
        A    : in  STD_LOGIC_VECTOR(3 downto 0);
        B    : in  STD_LOGIC_VECTOR(3 downto 0);
        Cin  : in  STD_LOGIC;
        Sum  : out STD_LOGIC_VECTOR(3 downto 0);
        Cout : out STD_LOGIC
    );
end ripple_carry_adder_4bit;

architecture Structural of ripple_carry_adder_4bit is
    -- Component declaration for full adder
    component full_adder
        Port (
            A     : in  STD_LOGIC;
            B     : in  STD_LOGIC;
            Cin   : in  STD_LOGIC;
            Sum   : out STD_LOGIC;
            Cout  : out STD_LOGIC
        );
    end component;

    -- Internal carry signals
    signal c : STD_LOGIC_VECTOR(3 downto 0);
begin
    -- Instantiate 4 full adders
    FA0: full_adder port map(A(0), B(0), Cin,      Sum(0), c(0));
    FA1: full_adder port map(A(1), B(1), c(0),    Sum(1), c(1));
    FA2: full_adder port map(A(2), B(2), c(1),    Sum(2), c(2));
    FA3: full_adder port map(A(3), B(3), c(2),    Sum(3), c(3));

    Cout <= c(3);
end Structural;