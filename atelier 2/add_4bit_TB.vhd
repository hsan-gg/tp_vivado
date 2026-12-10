----------------------------------------------------------------------------------
-- Atelier 2 - Partie 4 : Test bench de l'additionneur 4 bits (add_4bit)
-- Lit A et B depuis "input_file.txt" (une ligne = "AAAA BBBB")
-- et ecrit les resultats dans "ouput_file.txt".
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use STD.TEXTIO.ALL;

entity add_4bit_TB is
--  Port ( );
end add_4bit_TB;

architecture Behavioral of add_4bit_TB is

    constant N : INTEGER := 4;

    component add_4bit is
        generic ( N : INTEGER := 4 );
        Port ( A : in  STD_LOGIC_VECTOR (N-1 downto 0);
               B : in  STD_LOGIC_VECTOR (N-1 downto 0);
               S : out STD_LOGIC_VECTOR (N downto 0));
    end component;

    signal A_TB : STD_LOGIC_VECTOR (N-1 downto 0) := (others => '0');
    signal B_TB : STD_LOGIC_VECTOR (N-1 downto 0) := (others => '0');
    signal S_TB : STD_LOGIC_VECTOR (N downto 0);

begin

    -- device under test
    DUT : add_4bit generic map (N => N)
                   port map (A => A_TB, B => B_TB, S => S_TB);

    -- stimulus
    stimulus : process
        file Finput  : TEXT open READ_MODE  is "input_file.txt";
        file Foutput : TEXT open WRITE_MODE is "ouput_file.txt";

        variable current_read_line   : line;
        variable current_read_field1 : STD_LOGIC_VECTOR (N-1 downto 0);
        variable current_read_field2 : STD_LOGIC_VECTOR (N-1 downto 0);
        variable current_write_line  : line;
    begin
        while (not endfile(Finput)) loop
            readline(Finput, current_read_line);
            read(current_read_line, current_read_field1);
            read(current_read_line, current_read_field2);

            A_TB <= current_read_field1;
            B_TB <= current_read_field2;
            wait for 10 ns;

            assert unsigned(S_TB) = resize(unsigned(A_TB), N+1) + unsigned(B_TB)
                report "Erreur d'addition" severity error;

            write(current_write_line, string'("A = "));
            write(current_write_line, A_TB);
            write(current_write_line, string'(" B = "));
            write(current_write_line, B_TB);
            write(current_write_line, string'(" S = "));
            write(current_write_line, S_TB);
            write(current_write_line, string'("   ("));
            write(current_write_line, to_integer(unsigned(A_TB)));
            write(current_write_line, string'(" + "));
            write(current_write_line, to_integer(unsigned(B_TB)));
            write(current_write_line, string'(" = "));
            write(current_write_line, to_integer(unsigned(S_TB)));
            write(current_write_line, string'(")"));
            writeline(Foutput, current_write_line);
        end loop;

        file_close(Finput);
        file_close(Foutput);
        report "Simulation add_4bit terminee" severity note;
        wait;
    end process;

end Behavioral;
