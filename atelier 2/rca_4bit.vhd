library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Additionneur a propagation de retenue : N additionneurs complets en chaine
entity rca_4bit is
    generic (N : INTEGER := 4);
    Port ( A : in  STD_LOGIC_VECTOR (N-1 downto 0);
           B : in  STD_LOGIC_VECTOR (N-1 downto 0);
           S : out STD_LOGIC_VECTOR (N downto 0));
end rca_4bit;

architecture Structural of rca_4bit is
    component full_adder is
        Port ( A, B, Cin : in  STD_LOGIC;
               S, Cout   : out STD_LOGIC);
    end component;

    signal C : STD_LOGIC_VECTOR (N downto 0);   -- C(i) = retenue entrant dans l'etage i
begin
    C(0) <= '0';

    GEN_ADD : for i in 0 to N-1 generate
        FA : full_adder port map (A => A(i), B => B(i), Cin => C(i),
                                  S => S(i), Cout => C(i+1));
    end generate GEN_ADD;

    S(N) <= C(N);                               -- derniere retenue = bit de poids fort
end Structural;
