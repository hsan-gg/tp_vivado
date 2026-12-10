library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Detecteur de la sequence "101" : machine de Moore
entity DET_Moore is
    Port ( din   : in  STD_LOGIC;
           CLK   : in  STD_LOGIC;
           reset : in  STD_LOGIC;
           dout  : out STD_LOGIC);
end DET_Moore;

architecture Behavioral of DET_Moore is
    type Etat is (A, B, C, D);           -- A : rien, B : "1", C : "10", D : "101"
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
            when C => if din = '1' then futur <= D; else futur <= A; end if;
            when D => if din = '1' then futur <= B; else futur <= C; end if;
        end case;
    end process;

    -- 3) sortie : depend seulement de l'etat
    dout <= '1' when present = D else '0';

end Behavioral;
