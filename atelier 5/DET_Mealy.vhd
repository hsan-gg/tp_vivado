----------------------------------------------------------------------------------
-- Atelier 5 - Partie 1 : Detecteur de la sequence 101 - Machine de Mealy
-- (figure 2, avec recouvrement : 10101 donne deux detections)
--
--   Etat | din = 0     | din = 1
--   -----+-------------+------------
--    A   | A / 0       | B / 0        A : aucun element recu
--    B   | C / 0       | B / 0        B : "1" recu
--    C   | A / 0       | B / 1        C : "10" recu
--
-- Mealy : la sortie depend de l'etat ET de l'entree :
--   dout = '1' quand on est en C et que din = '1'.
-- reset asynchrone, actif a '1' (retour en A).
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DET_Mealy is
    Port ( din   : in  STD_LOGIC;
           CLK   : in  STD_LOGIC;
           reset : in  STD_LOGIC;
           dout  : out STD_LOGIC);
end DET_Mealy;

architecture Behavioral of DET_Mealy is

    type etat_type is (A, B, C);
    signal etat_present, etat_suivant : etat_type;

begin

    -- 1. registre d'etat (sequentiel)
    reg_etat : process (CLK, reset)
    begin
        if reset = '1' then
            etat_present <= A;
        elsif rising_edge(CLK) then
            etat_present <= etat_suivant;
        end if;
    end process;

    -- 2. etat suivant et sortie (combinatoire)
    comb : process (etat_present, din)
    begin
        -- valeurs par defaut
        etat_suivant <= etat_present;
        dout         <= '0';

        case etat_present is
            when A =>
                if din = '1' then
                    etat_suivant <= B;
                else
                    etat_suivant <= A;
                end if;

            when B =>
                if din = '1' then
                    etat_suivant <= B;
                else
                    etat_suivant <= C;
                end if;

            when C =>
                if din = '1' then
                    etat_suivant <= B;
                    dout         <= '1';      -- sequence 101 detectee
                else
                    etat_suivant <= A;
                end if;
        end case;
    end process;

end Behavioral;
