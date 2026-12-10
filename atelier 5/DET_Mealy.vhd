library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Detecteur de la sequence "101" : machine de Mealy
entity DET_Mealy is
    Port ( din   : in  STD_LOGIC;
           CLK   : in  STD_LOGIC;
           reset : in  STD_LOGIC;
           dout  : out STD_LOGIC);
end DET_Mealy;

architecture Behavioral of DET_Mealy is
    type Etat is (A, B, C);              -- A : rien recu, B : "1", C : "10"
    signal present, futur : Etat := A;
begin

    -- 1) registre d'etat
    process (CLK, reset)
    begin
        if reset = '1' then
            present <= A;
        elsif rising_edge(CLK) then
            present <= futur;
        end if;
    end process;

    -- 2) etat futur
    process (present, din)
    begin
        case present is
            when A => if din = '1' then futur <= B; else futur <= A; end if;
            when B => if din = '1' then futur <= B; else futur <= C; end if;
            when C => if din = '1' then futur <= B; else futur <= A; end if;
        end case;
    end process;

    -- 3) sortie : depend de l'etat ET de din
    dout <= '1' when (present = C and din = '1') else '0';

end Behavioral;
