----------------------------------------------------------------------------------
-- Atelier 3 - Partie 5 : Compteur modulo 8 asynchrone (compteur "ripple")
-- 3 bascules JK en mode basculement (J = K = '1').
-- Necessite BASCULE_JK.vhd dans le projet.
--
--   JK0 : horloge = CLK      -> Q(0) bascule a chaque front montant de CLK
--   JK1 : horloge = Qb(0)    -> Q(1) bascule quand Q(0) passe de 1 a 0
--   JK2 : horloge = Qb(1)    -> Q(2) bascule quand Q(1) passe de 1 a 0
--
-- Les bascules sont sensibles au front montant, donc on prend Qb (= not Q)
-- comme horloge de l'etage suivant : un front montant de Qb correspond a
-- un front descendant de Q, ce qui donne un comptage croissant 0,1,...,7,0.
--
-- Remarque : un compteur asynchrone (horloges derivees) est fait ici pour
-- l'exercice ; Vivado peut afficher des avertissements de timing a la synthese.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity COUNT_8 is
    Port ( CLK   : in  STD_LOGIC;
           Reset : in  STD_LOGIC;
           Q     : out STD_LOGIC_VECTOR (2 downto 0));
end COUNT_8;

architecture Structural of COUNT_8 is

    component BASCULE_JK is
        Port ( J     : in  STD_LOGIC;
               K     : in  STD_LOGIC;
               CLK   : in  STD_LOGIC;
               Reset : in  STD_LOGIC;
               Q     : out STD_LOGIC;
               Qb    : out STD_LOGIC);
    end component;

    signal Q_int  : STD_LOGIC_VECTOR (2 downto 0);
    signal Qb_int : STD_LOGIC_VECTOR (2 downto 0);

begin

    JK0 : BASCULE_JK port map (J => '1', K => '1', CLK => CLK,       Reset => Reset,
                               Q => Q_int(0), Qb => Qb_int(0));
    JK1 : BASCULE_JK port map (J => '1', K => '1', CLK => Qb_int(0), Reset => Reset,
                               Q => Q_int(1), Qb => Qb_int(1));
    JK2 : BASCULE_JK port map (J => '1', K => '1', CLK => Qb_int(1), Reset => Reset,
                               Q => Q_int(2), Qb => Qb_int(2));

    Q <= Q_int;

end Structural;
