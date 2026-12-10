library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Additionneur complet
entity Full_ADD is
    Port ( A    : in  STD_LOGIC;
           B    : in  STD_LOGIC;
           Cin  : in  STD_LOGIC;
           S    : out STD_LOGIC;
           Cout : out STD_LOGIC);
end Full_ADD;

architecture Behavioral of Full_ADD is
begin
    S    <= A xor B xor Cin;                              -- somme
    Cout <= (A and B) or (A and Cin) or (B and Cin);      -- retenue
end Behavioral;
