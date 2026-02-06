library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux4x1_structural is
    Port (
        D : in  STD_LOGIC_VECTOR(3 downto 0);  -- Inputs D0 to D3
        sel : in  STD_LOGIC_VECTOR(1 downto 0); -- Select lines
        Y : out STD_LOGIC                       -- Output
    );
end mux4x1_structural;

architecture Structural of mux4x1_structural is
    signal s0, s1 : STD_LOGIC;
    signal d0_sel, d1_sel, d2_sel, d3_sel : STD_LOGIC;
begin
    s0 <= sel(0);
    s1 <= sel(1);

    d0_sel <= D(0) and not s1 and not s0;
    d1_sel <= D(1) and not s1 and s0;
    d2_sel <= D(2) and s1 and not s0;
    d3_sel <= D(3) and s1 and s0;

    Y <= d0_sel or d1_sel or d2_sel or d3_sel;
end Structural;
