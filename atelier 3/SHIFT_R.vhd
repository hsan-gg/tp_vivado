----------------------------------------------------------------------------------
-- Atelier 3 - Partie 2 : Registre a decalage a droite 4 bits
-- Realise avec 4 bascules D (BASCULE_D.vhd doit etre dans le projet).
-- DATA entre par le bit de poids fort Q(3) et se decale vers Q(0) :
--   DATA -> Q(3) -> Q(2) -> Q(1) -> Q(0)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SHIFT_R is
    Port ( DATA : in  STD_LOGIC;
           CLK  : in  STD_LOGIC;
           Q    : out STD_LOGIC_VECTOR (3 downto 0));
end SHIFT_R;

architecture Structural of SHIFT_R is

    component BASCULE_D is
        Port ( D   : in  STD_LOGIC;
               CLK : in  STD_LOGIC;
               Q   : out STD_LOGIC);
    end component;

    -- signal interne : on ne peut pas relire un port "out"
    signal Q_int : STD_LOGIC_VECTOR (3 downto 0);

begin

    BD3 : BASCULE_D port map (D => DATA,     CLK => CLK, Q => Q_int(3));
    BD2 : BASCULE_D port map (D => Q_int(3), CLK => CLK, Q => Q_int(2));
    BD1 : BASCULE_D port map (D => Q_int(2), CLK => CLK, Q => Q_int(1));
    BD0 : BASCULE_D port map (D => Q_int(1), CLK => CLK, Q => Q_int(0));

    Q <= Q_int;

end Structural;
