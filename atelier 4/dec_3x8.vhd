----------------------------------------------------------------------------------
-- Atelier 4 - Partie 2 : Decodeur 3 vers 8 (structure hierarchique)
-- Realise selon le logigramme : un Dec_2x4 + un inverseur + 8 portes ET.
--   Dec_2x4 decode e_in(1 downto 0) -> d(3 downto 0)
--   s_out(i)   = d(i) and not e_in(2)    (i = 0..3)
--   s_out(i+4) = d(i) and e_in(2)        (i = 0..3)
-- G = '1' desactive Dec_2x4, donc toutes les sorties sont a 0.
-- Necessite dec_2x4.vhd dans le projet.
----------------------------------------------------------------------------------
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

    signal d       : STD_LOGIC_VECTOR (3 downto 0);   -- sorties du Dec_2x4
    signal e2_n    : STD_LOGIC;                       -- e_in(2) inverse

begin

    DEC : Dec_2x4 port map (G => G, e_in => e_in(1 downto 0), s_out => d);

    e2_n <= not e_in(2);

    GEN_AND : for i in 0 to 3 generate
        s_out(i)     <= d(i) and e2_n;      -- moitie basse  (e_in(2) = 0)
        s_out(i + 4) <= d(i) and e_in(2);   -- moitie haute  (e_in(2) = 1)
    end generate GEN_AND;

end Structural;
