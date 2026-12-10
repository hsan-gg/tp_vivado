----------------------------------------------------------------------------------
-- Atelier 5 - Partie 2 : Detecteur de la sequence 101 - Machine de Moore
-- (figure 3, avec recouvrement)
--
--   Etat (sortie) | din = 0 | din = 1
--   --------------+---------+--------
--    A  (Z = 0)   |   A     |   B
--    B  (Z = 0)   |   C     |   B
--    C  (Z = 0)   |   A     |   D
--    D  (Z = 1)   |   C     |   B
--
-- Moore : la sortie depend UNIQUEMENT de l'etat (dout = '1' en D).
-- Elle apparait donc un front d'horloge apres le dernier '1' de 101.
-- reset asynchrone, actif a '1' (retour en A).
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DET_Moore is
    Port ( din   : in  STD_LOGIC;
           CLK   : in  STD_LOGIC;
           reset : in  STD_LOGIC;
           dout  : out STD_LOGIC);
end DET_Moore;

architecture Behavioral of DET_Moore is

    type etat_type is (A, B, C, D);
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

    -- 2. calcul de l'etat suivant (combinatoire)
    next_state : process (etat_present, din)
    begin
        case etat_present is
            when A =>
                if din = '1' then etat_suivant <= B; else etat_suivant <= A; end if;
            when B =>
                if din = '1' then etat_suivant <= B; else etat_suivant <= C; end if;
            when C =>
                if din = '1' then etat_suivant <= D; else etat_suivant <= A; end if;
            when D =>
                if din = '1' then etat_suivant <= B; else etat_suivant <= C; end if;
        end case;
    end process;

    -- 3. sortie : fonction de l'etat seulement
    dout <= '1' when etat_present = D else '0';

end Behavioral;
