----------------------------------------------------------------------------------
-- Atelier 2 - Partie 4 : Multiplieur entrees 2 bits, sortie 4 bits
-- avec le package numeric_std.
-- 2 bits x 2 bits => resultat max 3 x 3 = 9, tient sur 4 bits.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mult_2bit is
    Port ( A : in  STD_LOGIC_VECTOR (1 downto 0);
           B : in  STD_LOGIC_VECTOR (1 downto 0);
           P : out STD_LOGIC_VECTOR (3 downto 0));
end mult_2bit;

architecture Behavioral of mult_2bit is
begin
    -- le produit de deux unsigned de 2 bits fait automatiquement 4 bits
    P <= std_logic_vector( unsigned(A) * unsigned(B) );
end Behavioral;
