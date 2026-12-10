----------------------------------------------------------------------------------
-- Atelier 3 - Parties 2 et 3 : Test bench commun SHIFT_R / SHIFT_L
-- Les deux registres recoivent la meme sequence serie sur DATA :
--   1, 0, 1, 1, 0, 0, 0, 0  (un bit par front montant, periode 20 ns)
-- Resultats attendus apres les 4 premiers fronts :
--   SHIFT_R : Q = "1101"  (le 1er bit recu est arrive en Q(0))
--   SHIFT_L : Q = "1011"  (le 1er bit recu est arrive en Q(3))
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity SHIFT_TB is
end SHIFT_TB;

architecture Behavioral of SHIFT_TB is

    component SHIFT_R is
        Port ( DATA : in  STD_LOGIC;
               CLK  : in  STD_LOGIC;
               Q    : out STD_LOGIC_VECTOR (3 downto 0));
    end component;

    component SHIFT_L is
        Port ( DATA : in  STD_LOGIC;
               CLK  : in  STD_LOGIC;
               Q    : out STD_LOGIC_VECTOR (3 downto 0));
    end component;

    constant T : time := 20 ns;

    signal DATA_TB : STD_LOGIC := '0';
    signal CLK_TB  : STD_LOGIC := '0';
    signal QR_TB   : STD_LOGIC_VECTOR (3 downto 0);
    signal QL_TB   : STD_LOGIC_VECTOR (3 downto 0);
    signal fin     : boolean := false;

    constant SEQ : STD_LOGIC_VECTOR (0 to 7) := "10110000";

begin

    DUT_R : SHIFT_R port map (DATA => DATA_TB, CLK => CLK_TB, Q => QR_TB);
    DUT_L : SHIFT_L port map (DATA => DATA_TB, CLK => CLK_TB, Q => QL_TB);

    -- horloge
    clk_process : process
    begin
        while not fin loop
            CLK_TB <= '0'; wait for T/2;
            CLK_TB <= '1'; wait for T/2;
        end loop;
        wait;
    end process;

    -- stimulus : DATA change sur le front descendant
    stimulus : process
    begin
        for i in SEQ'range loop
            DATA_TB <= SEQ(i);
            wait until rising_edge(CLK_TB);
            wait until falling_edge(CLK_TB);
            if i = 3 then
                assert QR_TB = "1101" report "Erreur SHIFT_R" severity error;
                assert QL_TB = "1011" report "Erreur SHIFT_L" severity error;
            end if;
        end loop;
        report "Simulation SHIFT_R / SHIFT_L terminee" severity note;
        fin <= true;
        wait;
    end process;

end Behavioral;
