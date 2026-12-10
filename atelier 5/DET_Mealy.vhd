library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DET_Mealy is
    Port ( din   : in  STD_LOGIC;
           CLK   : in  STD_LOGIC;
           reset : in  STD_LOGIC;
           dout  : out STD_LOGIC);
end DET_Mealy;

architecture Behavioral of DET_Mealy is
    type Etat is (A, B, C);          -- A : rien recu, B : "1" recu, C : "10" recu
    signal Etat_present, Etat_futur : Etat := A;
begin
    -- 1) process sequentiel : registre d'etat (reset asynchrone)
    Sequentiel_maj_etat : process (CLK, reset)
    begin
        if reset = '1' then
            Etat_present <= A;
        elsif (CLK'event and CLK = '1') then
            Etat_present <= Etat_futur;
        end if;
    end process Sequentiel_maj_etat;

    -- 2) process combinatoire : calcul de l'etat futur
    Combinatoire_etats : process (din, Etat_present)
    begin
        case Etat_present is
            when A =>
                if din = '1' then Etat_futur <= B;
                else              Etat_futur <= A;
                end if;
            when B =>
                if din = '0' then Etat_futur <= C;
                else              Etat_futur <= B;
                end if;
            when C =>
                if din = '1' then Etat_futur <= B;
                else              Etat_futur <= A;
                end if;
        end case;
    end process Combinatoire_etats;

    -- 3) process combinatoire : sortie de Mealy = f(etat present, entree)
    Combinatoire_sorties : process (din, Etat_present)
    begin
        case Etat_present is
            when C =>
                if din = '1' then dout <= '1';
                else              dout <= '0';
                end if;
            when others =>
                dout <= '0';
        end case;
    end process Combinatoire_sorties;
end Behavioral;
