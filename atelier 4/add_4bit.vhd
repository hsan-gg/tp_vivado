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
    process (A, B)
        variable D : unsigned (4 downto 0);
        variable E : unsigned (4 downto 0);
    begin
        D := '0' & unsigned(A);         -- extension a 5 bits pour garder la retenue
        E := '0' & unsigned(B);
        S <= std_logic_vector(D + E);
    end process;
end Behavioral;
