----------------------------------------------------------------------------------
-- Atelier 2 - Partie 2 : Additionneur complet (figure 3)
-- Deux demi-additionneurs + une porte OR :
--   HA1 : A + B          -> S1,  Cout1
--   HA2 : S1 + Cin       -> S,   Cout2
--   Cout = Cout1 or Cout2
-- Necessite Half_ADD.vhd dans le projet.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_adder is
    Port ( A    : in  STD_LOGIC;
           B    : in  STD_LOGIC;
           Cin  : in  STD_LOGIC;
           S    : out STD_LOGIC;
           Cout : out STD_LOGIC);
end full_adder;

architecture Structural of full_adder is

    component Half_ADD is
        Port ( A : in  STD_LOGIC;
               B : in  STD_LOGIC;
               S : out STD_LOGIC;
               C : out STD_LOGIC);
    end component;

    signal S1, Cout1, Cout2 : STD_LOGIC;

begin

    HA1 : Half_ADD port map (A => A,  B => B,   S => S1, C => Cout1);
    HA2 : Half_ADD port map (A => S1, B => Cin, S => S,  C => Cout2);

    Cout <= Cout1 or Cout2;

end Structural;
