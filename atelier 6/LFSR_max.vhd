----------------------------------------------------------------------------------
-- Atelier 6 - Partie 2, question 2 : LFSR 8 bits a longueur maximale
--
-- Matlab : primpoly(8) donne  D^8 + D^4 + D^3 + D^2 + 1
-- soit P(x) = 1 + x^2 + x^3 + x^4 + x^8 (polynome primitif).
-- Avec un polynome primitif de degre 8, la periode est maximale :
--   2^8 - 1 = 255 valeurs (tous les etats sauf "00000000").
--
-- Seule la retroaction change par rapport a LFSR.vhd :
--   x^2 -> S1,  x^3 -> S2,  x^4 -> S3,  x^8 -> S7
--   retro = S1 xor S2 xor S3 xor S7
-- Meme interface et meme commande START que LFSR.vhd.
-- Necessite DFF_RS.vhd dans le projet.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity LFSR_max is
    Port ( CLK   : in  STD_LOGIC;
           START : in  STD_LOGIC;
           S     : out STD_LOGIC_VECTOR (7 downto 0));
end LFSR_max;

architecture Structural of LFSR_max is

    component DFF_RS is
        Port ( D     : in  STD_LOGIC;
               Set   : in  STD_LOGIC;
               Reset : in  STD_LOGIC;
               CLK   : in  STD_LOGIC;
               Q     : out STD_LOGIC;
               Qn    : out STD_LOGIC);
    end component;

    signal etat     : STD_LOGIC_VECTOR (7 downto 0);
    signal entree_D : STD_LOGIC_VECTOR (7 downto 0);
    signal set_n    : STD_LOGIC_VECTOR (7 downto 0);
    signal reset_n  : STD_LOGIC_VECTOR (7 downto 0);
    signal retro    : STD_LOGIC;

begin

    -- retroaction : polynome primitif 1 + x^2 + x^3 + x^4 + x^8
    retro <= etat(1) xor etat(2) xor etat(3) xor etat(7);

    entree_D(0)          <= retro;
    entree_D(7 downto 1) <= etat(6 downto 0);

    set_n(0)            <= '1';
    reset_n(0)          <= START;
    set_n(7 downto 1)   <= (others => START);
    reset_n(7 downto 1) <= (others => '1');

    GEN_DFF : for i in 0 to 7 generate
        DFF_i : DFF_RS port map (D     => entree_D(i),
                                 Set   => set_n(i),
                                 Reset => reset_n(i),
                                 CLK   => CLK,
                                 Q     => etat(i),
                                 Qn    => open);
    end generate GEN_DFF;

    S <= etat;

end Structural;
