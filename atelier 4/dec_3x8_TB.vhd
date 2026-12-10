----------------------------------------------------------------------------------
-- Atelier 4 - Partie 2 : Test bench du decodeur 3 vers 8
-- Lit G et e_in depuis "input_file.txt" (une ligne = "G e_in", ex : "0 101")
-- et ecrit les resultats dans "output.txt".
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;   -- read/write de STD_LOGIC et STD_LOGIC_VECTOR
use STD.TEXTIO.ALL;              -- line, text, readline, writeline

entity dec_3x8_TB is
--  Port ( );
end dec_3x8_TB;

architecture Behavioral of dec_3x8_TB is

    component Dec_3x8 is
        Port ( G     : in  STD_LOGIC;
               e_in  : in  STD_LOGIC_VECTOR (2 downto 0);
               s_out : out STD_LOGIC_VECTOR (7 downto 0));
    end component;

    signal G_TB     : STD_LOGIC := '1';
    signal e_in_TB  : STD_LOGIC_VECTOR (2 downto 0) := "000";
    signal s_out_TB : STD_LOGIC_VECTOR (7 downto 0);

begin

    -- device under test
    dec_3_8 : Dec_3x8 port map (G => G_TB, e_in => e_in_TB, s_out => s_out_TB);

    -- stimulus
    stimulus : process
        -- relatif si le .txt est ajoute comme "simulation source",
        -- sinon chemin complet : "D:/.../projet.sim/input_file.txt"
        file Finput  : TEXT open READ_MODE  is "input_file.txt";
        file Foutput : TEXT open WRITE_MODE is "output.txt";

        variable current_read_line   : line;
        variable current_read_field1 : STD_LOGIC;
        variable current_read_field2 : STD_LOGIC_VECTOR (2 downto 0);
        variable current_write_line  : line;
        variable attendu             : STD_LOGIC_VECTOR (7 downto 0);
    begin
        while (not endfile(Finput)) loop
            -- 1. lecture des entrees
            readline(Finput, current_read_line);
            read(current_read_line, current_read_field1);
            read(current_read_line, current_read_field2);

            G_TB    <= current_read_field1;
            e_in_TB <= current_read_field2;
            wait for 20 ns;

            -- verification automatique
            attendu := (others => '0');
            if current_read_field1 = '0' then
                attendu(to_integer(unsigned(current_read_field2))) := '1';
            end if;
            assert s_out_TB = attendu report "Erreur de decodage" severity error;

            -- 2. ecriture des sorties
            write(current_write_line, string'("G = "));
            write(current_write_line, G_TB);
            write(current_write_line, string'("  e_in = "));
            write(current_write_line, e_in_TB);
            write(current_write_line, string'("  s_out = "));
            write(current_write_line, s_out_TB);
            writeline(Foutput, current_write_line);
        end loop;

        file_close(Finput);
        file_close(Foutput);
        report "Simulation dec_3x8 terminee" severity note;
        wait;
    end process;

end Behavioral;
