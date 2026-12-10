----------------------------------------------------------------------------------
-- Atelier 3 - Partie 1 : Test bench de la bascule D
-- Horloge de periode 20 ns. D change volontairement entre les fronts
-- pour montrer que Q ne recopie D qu'au front montant (une impulsion
-- courte de D entre deux fronts n'a aucun effet sur Q).
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity BASCULE_D_TB is
end BASCULE_D_TB;

architecture Behavioral of BASCULE_D_TB is

    component BASCULE_D is
        Port ( D   : in  STD_LOGIC;
               CLK : in  STD_LOGIC;
               Q   : out STD_LOGIC);
    end component;

    constant T : time := 20 ns;

    signal D_TB   : STD_LOGIC := '0';
    signal CLK_TB : STD_LOGIC := '0';
    signal Q_TB   : STD_LOGIC;
    signal fin    : boolean := false;

begin

    DUT : BASCULE_D port map (D => D_TB, CLK => CLK_TB, Q => Q_TB);

    -- horloge
    clk_process : process
    begin
        while not fin loop
            CLK_TB <= '0'; wait for T/2;
            CLK_TB <= '1'; wait for T/2;
        end loop;
        wait;
    end process;

    -- stimulus
    stimulus : process
    begin
        -- fronts montants a 10, 30, 50, 70, 90, 110 ns
        D_TB <= '1'; wait for 15 ns;   -- front 10 ns : Q = 1
        D_TB <= '0'; wait for 20 ns;   -- front 30 ns : Q = 0
        D_TB <= '1'; wait for 10 ns;   -- impulsion 35-45 ns, aucun front :
                                       -- ignoree, Q reste a 0
        D_TB <= '0'; wait for 20 ns;   -- front 50 ns : Q = 0
        D_TB <= '1'; wait for 20 ns;   -- front 70 ns : Q = 1
        D_TB <= '0'; wait for 40 ns;   -- front 90 ns : Q = 0
        fin <= true;
        wait;
    end process;

end Behavioral;
