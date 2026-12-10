----------------------------------------------------------------------------------
-- Atelier 2 - Partie 3 : Additionneur N bits a propagation de retenue
-- (Ripple Carry Adder, figure 4), N = 4 par defaut.
-- Construit avec N composants full_adder (necessite full_adder.vhd
-- et Half_ADD.vhd dans le projet).
--   S(N-1 downto 0) = somme,  S(N) = retenue finale C(N-1)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity rca_4bit is
    generic ( N : INTEGER := 4 );
    Port ( A : in  STD_LOGIC_VECTOR (N-1 downto 0);
           B : in  STD_LOGIC_VECTOR (N-1 downto 0);
           S : out STD_LOGIC_VECTOR (N downto 0));
end rca_4bit;

architecture Structural of rca_4bit is

    component full_adder is
        Port ( A    : in  STD_LOGIC;
               B    : in  STD_LOGIC;
               Cin  : in  STD_LOGIC;
               S    : out STD_LOGIC;
               Cout : out STD_LOGIC);
    end component;

    -- C(0) = retenue d'entree (0), C(i+1) = retenue sortant de l'etage i
    signal C : STD_LOGIC_VECTOR (N downto 0);

begin

    C(0) <= '0';

    GEN_ADD : for i in 0 to N-1 generate
        FA_i : full_adder port map (A    => A(i),
                                    B    => B(i),
                                    Cin  => C(i),
                                    S    => S(i),
                                    Cout => C(i+1));
    end generate GEN_ADD;

    S(N) <= C(N);

end Structural;
