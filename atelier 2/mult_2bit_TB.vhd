----------------------------------------------------------------------------------
-- Atelier 2 - Partie 4 : Test bench du multiplieur 2 bits x 2 bits
-- Lit A et B depuis "input_mult.txt" (une ligne = "AA BB")
-- et ecrit les resultats dans "ouput_file.txt".
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use STD.TEXTIO.ALL;

entity mult_2bit_TB is
--  Port ( );
end mult_2bit_TB;

architecture Behavioral of mult_2bit_TB is

    component mult_2bit is
        Port ( A : in  STD_LOGIC_VECTOR (1 downto 0);
               B : in  STD_LOGIC_VECTOR (1 downto 0);
               P : out STD_LOGIC_VECTOR (3 downto 0));
    end component;

    signal A_TB : STD_LOGIC_VECTOR (1 downto 0) := (others => '0');
    signal B_TB : STD_LOGIC_VECTOR (1 downto 0) := (others => '0');
    signal P_TB : STD_LOGIC_VECTOR (3 downto 0);

begin

    -- device under test
    DUT : mult_2bit port map (A => A_TB, B => B_TB, P => P_TB);

    -- stimulus
    stimulus : process
        file Finput  : TEXT open READ_MODE  is "input_mult.txt";
        file Foutput : TEXT open WRITE_MODE is "ouput_file.txt";

        variable current_read_line   : line;
        variable current_read_field1 : STD_LOGIC_VECTOR (1 downto 0);
        variable current_read_field2 : STD_LOGIC_VECTOR (1 downto 0);
        variable current_write_line  : line;
    begin
        while (not endfile(Finput)) loop
            readline(Finput, current_read_line);
            read(current_read_line, current_read_field1);
            read(current_read_line, current_read_field2);

            A_TB <= current_read_field1;
            B_TB <= current_read_field2;
            wait for 10 ns;

            assert to_integer(unsigned(P_TB)) =
                   to_integer(unsigned(A_TB)) * to_integer(unsigned(B_TB))
                report "Erreur de multiplication" severity error;

            write(current_write_line, string'("A = "));
            write(current_write_line, A_TB);
            write(current_write_line, string'(" B = "));
            write(current_write_line, B_TB);
            write(current_write_line, string'(" P = "));
            write(current_write_line, P_TB);
            write(current_write_line, string'("   ("));
            write(current_write_line, to_integer(unsigned(A_TB)));
            write(current_write_line, string'(" x "));
            write(current_write_line, to_integer(unsigned(B_TB)));
            write(current_write_line, string'(" = "));
            write(current_write_line, to_integer(unsigned(P_TB)));
            write(current_write_line, string'(")"));
            writeline(Foutput, current_write_line);
        end loop;

        file_close(Finput);
        file_close(Foutput);
        report "Simulation mult_2bit terminee" severity note;
        wait;
    end process;

end Behavioral;
