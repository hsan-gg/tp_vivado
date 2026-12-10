----------------------------------------------------------------------------------
-- Atelier 3 - Partie 3 : Registre a decalage a gauche 4 bits
-- Realise avec 4 bascules D (BASCULE_D.vhd doit etre dans le projet).
-- DATA entre par le bit de poids faible Q(0) et se decale vers Q(3) :
--   DATA -> Q(0) -> Q(1) -> Q(2) -> Q(3)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SHIFT_L is
    Port ( DATA : in  STD_LOGIC;
           CLK  : in  STD_LOGIC;
           Q    : out STD_LOGIC_VECTOR (3 downto 0));
end SHIFT_L;

architecture Structural of SHIFT_L is

    component BASCULE_D is
        Port ( D   : in  STD_LOGIC;
               CLK : in  STD_LOGIC;
               Q   : out STD_LOGIC);
    end component;

    signal Q_int : STD_LOGIC_VECTOR (3 downto 0);

begin

    BD0 : BASCULE_D port map (D => DATA,     CLK => CLK, Q => Q_int(0));

    GEN_SHIFT : for i in 1 to 3 generate
        BDi : BASCULE_D port map (D => Q_int(i-1), CLK => CLK, Q => Q_int(i));
    end generate GEN_SHIFT;

    Q <= Q_int;

end Structural;
