library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Dec_3x8 is
    Port ( G     : in  STD_LOGIC;
           e_in  : in  STD_LOGIC_VECTOR (2 downto 0);
           s_out : out STD_LOGIC_VECTOR (7 downto 0));
end Dec_3x8;

architecture Structural of Dec_3x8 is
    component Dec_2x4 is
        Port ( G     : in  STD_LOGIC;
               e_in  : in  STD_LOGIC_VECTOR (1 downto 0);
               s_out : out STD_LOGIC_VECTOR (3 downto 0));
    end component;

    signal s_in : STD_LOGIC_VECTOR (3 downto 0);   -- sorties du decodeur 2x4
begin
    DEC : Dec_2x4 port map (G => G, e_in => e_in(1 downto 0), s_out => s_in);

    -- e_in(2) = '0' : moitie basse ; e_in(2) = '1' : moitie haute
    s_out(0) <= s_in(0) and (not e_in(2));
    s_out(1) <= s_in(1) and (not e_in(2));
    s_out(2) <= s_in(2) and (not e_in(2));
    s_out(3) <= s_in(3) and (not e_in(2));
    s_out(4) <= s_in(0) and e_in(2);
    s_out(5) <= s_in(1) and e_in(2);
    s_out(6) <= s_in(2) and e_in(2);
    s_out(7) <= s_in(3) and e_in(2);
end Structural;
