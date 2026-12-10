----------------------------------------------------------------------------------
-- Atelier 3 - Partie 5 : Bascule JK sensible au front montant
-- avec Reset asynchrone (actif a '1').
--   J K | Q+
--   0 0 | Q     (memoire)
--   0 1 | 0     (mise a 0)
--   1 0 | 1     (mise a 1)
--   1 1 | not Q (basculement)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity BASCULE_JK is
    Port ( J     : in  STD_LOGIC;
           K     : in  STD_LOGIC;
           CLK   : in  STD_LOGIC;
           Reset : in  STD_LOGIC;
           Q     : out STD_LOGIC;
           Qb    : out STD_LOGIC);
end BASCULE_JK;

architecture Behavioral of BASCULE_JK is
    signal Q_int : STD_LOGIC := '0';
begin

    process (CLK, Reset)
    begin
        if Reset = '1' then
            Q_int <= '0';
        elsif rising_edge(CLK) then
            if    J = '0' and K = '0' then Q_int <= Q_int;
            elsif J = '0' and K = '1' then Q_int <= '0';
            elsif J = '1' and K = '0' then Q_int <= '1';
            else                           Q_int <= not Q_int;
            end if;
        end if;
    end process;

    Q  <= Q_int;
    Qb <= not Q_int;

end Behavioral;
