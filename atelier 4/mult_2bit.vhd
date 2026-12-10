----------------------------------------------------------------------------------
-- Atelier 4 - Partie 3 : Multiplieur 2 bits x 2 bits (numeric_std)
-- 2 entrees sur 2 bits, sortie sur 4 bits (max 3 x 3 = 9).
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
