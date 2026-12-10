----------------------------------------------------------------------------------
-- Atelier 1 : Initiation a l'environnement VIVADO
-- Demi-additionneur (Half Adder)
--   S = A xor B   (somme)
--   R = A and B   (retenue)
-- Cible : xc7a35tcpg236-1 (Basys 3)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Half_ADD is
    Port ( A : in  STD_LOGIC;
           B : in  STD_LOGIC;
           S : out STD_LOGIC;
           R : out STD_LOGIC);
end Half_ADD;

architecture Behavioral of Half_ADD is
begin
    S <= A xor B;
    R <= A and B;
end Behavioral;
