----------------------------------------------------------------------------------
-- Testbench de l'additionneur complet
-- A ajouter avec "Add or create simulation sources".
-- Parcourt les 8 combinaisons de A, B, Cin (100 ns chacune => 800 ns,
-- donc visible avec un intervalle de simulation de 1000 ns).
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Full_ADD_TB is
end Full_ADD_TB;

architecture Behavioral of Full_ADD_TB is

    component Full_ADD
        Port ( A    : in  STD_LOGIC;
               B    : in  STD_LOGIC;
               Cin  : in  STD_LOGIC;
               S    : out STD_LOGIC;
               Cout : out STD_LOGIC);
    end component;

    signal A, B, Cin : STD_LOGIC := '0';
    signal S, Cout   : STD_LOGIC;

begin

    UUT : Full_ADD port map (A => A, B => B, Cin => Cin, S => S, Cout => Cout);

    stim : process
        variable v   : unsigned(2 downto 0);
        variable sum : integer;
    begin
        for i in 0 to 7 loop
            v   := to_unsigned(i, 3);
            A   <= v(2);
            B   <= v(1);
            Cin <= v(0);
            wait for 100 ns;

            -- verification : Cout & S doit valoir A + B + Cin
            sum := to_integer(unsigned'('0' & v(2))) +
                   to_integer(unsigned'('0' & v(1))) +
                   to_integer(unsigned'('0' & v(0)));
            assert (to_integer(unsigned'(Cout & S)) = sum)
                report "Erreur pour l'entree " & integer'image(i) severity error;
        end loop;

        report "Simulation Full_ADD terminee" severity note;
        wait;
    end process;

end Behavioral;
