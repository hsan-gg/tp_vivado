library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Additionneur complet fait de deux demi-additionneurs et d'une porte OR
entity full_adder is
    Port ( A    : in  STD_LOGIC;
           B    : in  STD_LOGIC;
           Cin  : in  STD_LOGIC;
           S    : out STD_LOGIC;
           Cout : out STD_LOGIC);
end full_adder;

architecture Structural of full_adder is
    component Half_ADD is
        Port ( A, B : in  STD_LOGIC;
               S, C : out STD_LOGIC);
    end component;

    signal S1, C1, C2 : STD_LOGIC;     -- fils internes
begin
    HA1 : Half_ADD port map (A => A,  B => B,   S => S1, C => C1);   -- A + B
    HA2 : Half_ADD port map (A => S1, B => Cin, S => S,  C => C2);   -- + Cin
    Cout <= C1 or C2;
end Structural;
