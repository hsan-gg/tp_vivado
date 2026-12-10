----------------------------------------------------------------------------------
-- Atelier 4 - Partie 3 : Additionneur 4 bits (numeric_std)
-- 2 entrees sur 4 bits, sortie sur 5 bits (S(4) = retenue).
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity add_4bit is
    Port ( A : in  STD_LOGIC_VECTOR (3 downto 0);
           B : in  STD_LOGIC_VECTOR (3 downto 0);
           S : out STD_LOGIC_VECTOR (4 downto 0));
end add_4bit;

architecture Behavioral of add_4bit is
begin
    -- extension a 5 bits avant l'addition pour garder la retenue
    S <= std_logic_vector( resize(unsigned(A), 5) + resize(unsigned(B), 5) );
end Behavioral;
