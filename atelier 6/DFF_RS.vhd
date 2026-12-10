----------------------------------------------------------------------------------
-- Atelier 6 - Partie 1 : Bascule D, front montant, Set et Reset asynchrones
-- Set et Reset sont actifs au niveau bas ('0').
--   Reset = '0'              -> Q = 0 immediatement (prioritaire)
--   Set   = '0' (Reset = '1')-> Q = 1 immediatement
--   Set = Reset = '1'        -> Q prend D au front montant de CLK
-- (l'enonce nomme l'entite DFF_SR dans le texte et DFF_RS dans le code :
--  on garde DFF_RS, comme dans la declaration de l'entite et le test bench)
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DFF_RS is
    Port ( D     : in  STD_LOGIC;
           Set   : in  STD_LOGIC;
           Reset : in  STD_LOGIC;
           CLK   : in  STD_LOGIC;
           Q     : out STD_LOGIC;
           Qn    : out STD_LOGIC);
end DFF_RS;

architecture Behavioral of DFF_RS is
    signal Q_int : STD_LOGIC := '0';
begin

    -- Set et Reset dans la liste de sensibilite : ils sont asynchrones
    process (CLK, Set, Reset)
    begin
        if Reset = '0' then
            Q_int <= '0';
        elsif Set = '0' then
            Q_int <= '1';
        elsif rising_edge(CLK) then
            Q_int <= D;
        end if;
    end process;

    Q  <= Q_int;
    Qn <= not Q_int;

end Behavioral;
