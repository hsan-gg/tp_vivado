----------------------------------------------------------------------------------
-- Atelier 2 - Partie 2 : Test bench de l'additionneur complet
-- Lit les entrees depuis "input_full.txt" (une ligne = "A B Cin")
-- et affiche les sorties sur la console.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use STD.TEXTIO.ALL;

entity full_adder_TB is
--  Port ( );
end full_adder_TB;

architecture Behavioral of full_adder_TB is

    component full_adder is
        Port ( A    : in  STD_LOGIC;
               B    : in  STD_LOGIC;
               Cin  : in  STD_LOGIC;
               S    : out STD_LOGIC;
               Cout : out STD_LOGIC);
    end component;

    signal A_TB, B_TB, Cin_TB : STD_LOGIC;
    signal S_TB, Cout_TB      : STD_LOGIC;

begin

    -- device under test
    DUT : full_adder port map (A => A_TB, B => B_TB, Cin => Cin_TB,
                               S => S_TB, Cout => Cout_TB);

    -- stimulus
    stimulus : process
        file Finput : TEXT open READ_MODE is "input_full.txt";

        variable current_read_line   : line;
        variable current_read_field1 : STD_LOGIC;
        variable current_read_field2 : STD_LOGIC;
        variable current_read_field3 : STD_LOGIC;
        variable current_write_line  : line;
    begin
        while (not endfile(Finput)) loop
            readline(Finput, current_read_line);
            read(current_read_line, current_read_field1);
            read(current_read_line, current_read_field2);
            read(current_read_line, current_read_field3);

            A_TB   <= current_read_field1;
            B_TB   <= current_read_field2;
            Cin_TB <= current_read_field3;
            wait for 10 ns;

            write(current_write_line, string'("A = "));
            write(current_write_line, A_TB);
            write(current_write_line, string'(" B = "));
            write(current_write_line, B_TB);
            write(current_write_line, string'(" Cin = "));
            write(current_write_line, Cin_TB);
            write(current_write_line, string'(" S = "));
            write(current_write_line, S_TB);
            write(current_write_line, string'(" Cout = "));
            write(current_write_line, Cout_TB);
            writeline(OUTPUT, current_write_line);
        end loop;
        wait;
    end process;

end Behavioral;
