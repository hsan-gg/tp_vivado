library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Demi-additionneur (retenue nommee C, comme dans le testbench)
entity Half_ADD is
    Port ( A : in  STD_LOGIC;
           B : in  STD_LOGIC;
           S : out STD_LOGIC;
           C : out STD_LOGIC);
end Half_ADD;

architecture Behavioral of Half_ADD is
begin
    S <= A xor B;    -- somme
    C <= A and B;    -- retenue
end Behavioral;
