----------------------------------------------------------------------------------
-- Atelier 2 - Partie 4 : Additionneur 4 bits avec le package numeric_std
-- Meme interface que rca_4bit : S sur N+1 bits (retenue en S(N)).
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity add_4bit is
    generic ( N : INTEGER := 4 );
    Port ( A : in  STD_LOGIC_VECTOR (N-1 downto 0);
           B : in  STD_LOGIC_VECTOR (N-1 downto 0);
           S : out STD_LOGIC_VECTOR (N downto 0));
end add_4bit;

architecture Behavioral of add_4bit is
begin
    -- on etend A et B a N+1 bits pour garder la retenue
    S <= std_logic_vector( resize(unsigned(A), N+1) + resize(unsigned(B), N+1) );
end Behavioral;
