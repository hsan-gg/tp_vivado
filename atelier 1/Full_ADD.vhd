----------------------------------------------------------------------------------
-- Atelier 1 : Initiation a l'environnement VIVADO
-- Additionneur complet (Full Adder)
--   S    = A xor B xor Cin
--   Cout = (A and B) or (Cin and (A xor B))
-- Realise avec deux demi-additionneurs (Half_ADD) et une porte OR.
-- Le fichier Half_ADD.vhd doit etre present dans le projet.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Full_ADD is
    Port ( A    : in  STD_LOGIC;
           B    : in  STD_LOGIC;
           Cin  : in  STD_LOGIC;
           S    : out STD_LOGIC;
           Cout : out STD_LOGIC);
end Full_ADD;

architecture Structural of Full_ADD is

    component Half_ADD
        Port ( A : in  STD_LOGIC;
               B : in  STD_LOGIC;
               S : out STD_LOGIC;
               R : out STD_LOGIC);
    end component;

    signal S1, R1, R2 : STD_LOGIC;

begin

    -- 1er demi-additionneur : A + B
    HA1 : Half_ADD port map (A => A,   B => B,  S => S1, R => R1);

    -- 2e demi-additionneur : (A xor B) + Cin
    HA2 : Half_ADD port map (A => S1,  B => Cin, S => S,  R => R2);

    -- Retenue de sortie
    Cout <= R1 or R2;

end Structural;

-- Variante equivalente (equations logiques directes), si on ne veut pas
-- utiliser Half_ADD :
--
-- architecture Behavioral of Full_ADD is
-- begin
--     S    <= A xor B xor Cin;
--     Cout <= (A and B) or (A and Cin) or (B and Cin);
-- end Behavioral;
