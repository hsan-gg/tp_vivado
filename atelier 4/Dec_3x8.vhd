library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Decodeur 3 vers 8 fait d'un decodeur 2 vers 4
-- e_in(2) choisit la moitie basse (0) ou haute (1) des sorties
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

    s_out(3 downto 0) <= s_in when e_in(2) = '0' else "0000";
    s_out(7 downto 4) <= s_in when e_in(2) = '1' else "0000";
end Structural;
