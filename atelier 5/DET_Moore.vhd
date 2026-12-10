library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DET_Moore is
    Port ( din   : in  STD_LOGIC;
           CLK   : in  STD_LOGIC;
           reset : in  STD_LOGIC;
           dout  : out STD_LOGIC);
end DET_Moore;

architecture Behavioral of DET_Moore is
    type Etat is (A, B, C, D);       -- D : sequence 101 detectee
    signal Etat_present, Etat_futur : Etat := A;
begin
    Sequentiel_maj_etat : process (CLK, reset)
    begin
        if reset = '1' then
            Etat_present <= A;
        elsif (CLK'event and CLK = '1') then
            Etat_present <= Etat_futur;
        end if;
    end process Sequentiel_maj_etat;

    Combinatoire_etats : process (din, Etat_present)
    begin
        case Etat_present is
            when A =>
                if din = '1' then Etat_futur <= B; else Etat_futur <= A; end if;
            when B =>
                if din = '0' then Etat_futur <= C; else Etat_futur <= B; end if;
            when C =>
                if din = '1' then Etat_futur <= D; else Etat_futur <= A; end if;
            when D =>
                if din = '1' then Etat_futur <= B; else Etat_futur <= C; end if;
        end case;
    end process Combinatoire_etats;

    -- sortie de Moore = f(etat present) seulement
    Combinatoire_sorties : process (Etat_present)
    begin
        case Etat_present is
            when D      => dout <= '1';
            when others => dout <= '0';
        end case;
    end process Combinatoire_sorties;
end Behavioral;
