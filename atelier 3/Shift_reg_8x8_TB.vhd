----------------------------------------------------------------------------------
-- Atelier 3 - Partie 4 : Test bench du registre a decalage 8x8
-- Lit Din depuis "input_file.txt" (une valeur 8 bits par ligne),
-- applique une valeur par front montant et ecrit Din, Dout0..Dout3
-- dans "output_file.txt".
-- A la fin, un Reset asynchrone (hors front d'horloge) remet tout a 0.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use STD.TEXTIO.ALL;

entity Shift_reg_8x8_TB is
--  Port ( );
end Shift_reg_8x8_TB;

architecture Behavioral of Shift_reg_8x8_TB is

    component Shift_reg_8x8 is
        Port ( CLK   : in  STD_LOGIC;
               Reset : in  STD_LOGIC;
               Din   : in  STD_LOGIC_VECTOR (7 downto 0);
               Dout0 : out STD_LOGIC_VECTOR (7 downto 0);
               Dout1 : out STD_LOGIC_VECTOR (7 downto 0);
               Dout2 : out STD_LOGIC_VECTOR (7 downto 0);
               Dout3 : out STD_LOGIC_VECTOR (7 downto 0));
    end component;

    constant T : time := 20 ns;

    signal CLK_TB   : STD_LOGIC := '0';
    signal Reset_TB : STD_LOGIC := '1';
    signal Din_TB   : STD_LOGIC_VECTOR (7 downto 0) := (others => '0');
    signal Dout0_TB, Dout1_TB, Dout2_TB, Dout3_TB : STD_LOGIC_VECTOR (7 downto 0);
    signal fin      : boolean := false;

begin

    -- device under test
    DUT : Shift_reg_8x8 port map (CLK => CLK_TB, Reset => Reset_TB, Din => Din_TB,
                                  Dout0 => Dout0_TB, Dout1 => Dout1_TB,
                                  Dout2 => Dout2_TB, Dout3 => Dout3_TB);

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
        -- relatif si le .txt est ajoute comme "simulation source",
        -- sinon chemin complet : "D:/.../projet.sim/input_file.txt"
        file Finput  : TEXT open READ_MODE  is "input_file.txt";
        file Foutput : TEXT open WRITE_MODE is "output_file.txt";

        variable current_read_line  : line;
        variable current_read_field : STD_LOGIC_VECTOR (7 downto 0);
        variable current_write_line : line;

        procedure ecrire_sorties is
        begin
            write(current_write_line, string'("Din = "));
            write(current_write_line, Din_TB);
            write(current_write_line, string'("  Dout0 = "));
            write(current_write_line, Dout0_TB);
            write(current_write_line, string'("  Dout1 = "));
            write(current_write_line, Dout1_TB);
            write(current_write_line, string'("  Dout2 = "));
            write(current_write_line, Dout2_TB);
            write(current_write_line, string'("  Dout3 = "));
            write(current_write_line, Dout3_TB);
            writeline(Foutput, current_write_line);
        end procedure;

    begin
        -- reset initial
        Reset_TB <= '1';
        wait for 25 ns;
        Reset_TB <= '0';

        -- lecture ligne par ligne, une valeur par periode d'horloge
        while (not endfile(Finput)) loop
            readline(Finput, current_read_line);
            read(current_read_line, current_read_field);

            wait until falling_edge(CLK_TB);   -- Din change loin du front actif
            Din_TB <= current_read_field;
            wait until rising_edge(CLK_TB);    -- decalage
            wait for 1 ns;                     -- laisser les sorties se mettre a jour
            ecrire_sorties;
        end loop;

        -- test du reset asynchrone (au milieu d'une periode)
        wait until falling_edge(CLK_TB);
        wait for 3 ns;
        Reset_TB <= '1';
        wait for 1 ns;
        write(current_write_line, string'("--- Reset asynchrone ---"));
        writeline(Foutput, current_write_line);
        ecrire_sorties;
        assert Dout0_TB = x"00" and Dout3_TB = x"00"
            report "Erreur : le reset n'a pas remis les sorties a 0" severity error;

        wait for 2*T;
        file_close(Finput);
        file_close(Foutput);
        report "Simulation Shift_reg_8x8 terminee" severity note;
        fin <= true;
        wait;
    end process;

end Behavioral;
