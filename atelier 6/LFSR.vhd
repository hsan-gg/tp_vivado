----------------------------------------------------------------------------------
-- Atelier 6 - Partie 2 : LFSR 8 bits, polynome P(x) = 1 + x^3 + x^8 (figure 2)
-- 8 bascules DFF_RS en serie : S0 -> S1 -> ... -> S7
-- Retroaction : D de la 1re bascule = S2 xor S7
-- Necessite DFF_RS.vhd dans le projet.
--
-- START (voir enonce) :
--   START = '0' : 1re bascule  : Set = '1', Reset = '0'  -> S0 = 0
--                 autres       : Set = '0', Reset = '1'  -> S1..S7 = 1
--                 => etat initial S = "11111110" (evite "00000000" bloquant)
--   START = '1' : tous les Set/Reset a '1' (inactifs) -> le LFSR tourne
--
-- Avec ce polynome (non primitif), la periode est de 217 valeurs
-- (et non 2^8 - 1 = 255) : voir LFSR_max.vhd pour la version maximale.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity LFSR is
    Port ( CLK   : in  STD_LOGIC;
           START : in  STD_LOGIC;
           S     : out STD_LOGIC_VECTOR (7 downto 0));
end LFSR;

architecture Structural of LFSR is

    component DFF_RS is
        Port ( D     : in  STD_LOGIC;
               Set   : in  STD_LOGIC;
               Reset : in  STD_LOGIC;
               CLK   : in  STD_LOGIC;
               Q     : out STD_LOGIC;
               Qn    : out STD_LOGIC);
    end component;

    signal etat     : STD_LOGIC_VECTOR (7 downto 0);   -- etat courant S7..S0
    signal entree_D : STD_LOGIC_VECTOR (7 downto 0);   -- entrees D des bascules
    signal set_n    : STD_LOGIC_VECTOR (7 downto 0);   -- entrees Set (actives a 0)
    signal reset_n  : STD_LOGIC_VECTOR (7 downto 0);   -- entrees Reset (actives a 0)
    signal retro    : STD_LOGIC;                       -- bit de retroaction

begin

    -- retroaction : polynome 1 + x^3 + x^8  ->  S2 xor S7
    retro <= etat(2) xor etat(7);

    -- entrees D : la 1re recoit la retroaction, les autres decalent
    entree_D(0)          <= retro;
    entree_D(7 downto 1) <= etat(6 downto 0);

    -- commande des Set / Reset par START
    set_n(0)            <= '1';                              -- 1re bascule : jamais Set
    reset_n(0)          <= START;                            -- START = 0 -> S0 = 0
    set_n(7 downto 1)   <= (others => START);                -- START = 0 -> S1..S7 = 1
    reset_n(7 downto 1) <= (others => '1');                  -- jamais Reset

    -- instanciation des 8 bascules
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
