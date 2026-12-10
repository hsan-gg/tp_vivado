----------------------------------------------------------------------------------
-- Atelier 6 - Partie 1 : Bascule D, front montant, RAZ synchrone
-- RAZ actif au niveau bas ('0') : la remise a zero n'a lieu qu'au front
-- montant de CLK (synchrone).
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DFF_RAZ is
    Port ( D   : in  STD_LOGIC;
           CLK : in  STD_LOGIC;
           RAZ : in  STD_LOGIC;
           Q   : out STD_LOGIC;
           Qn  : out STD_LOGIC);
end DFF_RAZ;

architecture Behavioral of DFF_RAZ is
    signal Q_int : STD_LOGIC := '0';
begin

    -- seule CLK est dans la liste de sensibilite : RAZ est synchrone
    process (CLK)
    begin
        if rising_edge(CLK) then
            if RAZ = '0' then
                Q_int <= '0';        -- remise a zero synchrone
            else
                Q_int <= D;          -- fonctionnement normal
            end if;
        end if;
    end process;

    Q  <= Q_int;
    Qn <= not Q_int;

end Behavioral;
