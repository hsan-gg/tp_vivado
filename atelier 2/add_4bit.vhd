library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Additionneur 4 bits avec numeric_std (sortie sur 5 bits pour garder la retenue)
entity add_4bit is
    Port ( A : in  STD_LOGIC_VECTOR (3 downto 0);
           B : in  STD_LOGIC_VECTOR (3 downto 0);
           S : out STD_LOGIC_VECTOR (4 downto 0));
end add_4bit;

architecture Behavioral of add_4bit is
begin
    -- '0' & ... passe chaque operande sur 5 bits avant l'addition
    S <= std_logic_vector(('0' & unsigned(A)) + ('0' & unsigned(B)));
end Behavioral;
