library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use STD.TEXTIO.ALL;

-- Testbench de Half_ADD : lit A et B dans un fichier, affiche le resultat dans la console Tcl
entity Half_ADD_TB is
end Half_ADD_TB;

architecture Behavioral of Half_ADD_TB is
    component Half_ADD is
        Port ( A, B : in  STD_LOGIC;
               S, C : out STD_LOGIC);
    end component;

    signal A_TB, B_TB, S_TB, C_TB : STD_LOGIC;
begin
    DUT : Half_ADD port map (A => A_TB, B => B_TB, S => S_TB, C => C_TB);

    process
        file Fin : TEXT open READ_MODE is "C:/TP/Project_ADD/Project_ADD.sim/input_file.txt";
        variable Lin, Lout : line;
        variable va, vb    : STD_LOGIC;
    begin
        while not endfile(Fin) loop
            -- lire une ligne "A B"
            readline(Fin, Lin);
            read(Lin, va);
            read(Lin, vb);
            A_TB <= va;
            B_TB <= vb;
            wait for 10 ns;

            -- afficher "A = . B = . S = . C = ."
            write(Lout, string'("A = "));  write(Lout, A_TB);
            write(Lout, string'(" B = ")); write(Lout, B_TB);
            write(Lout, string'(" S = ")); write(Lout, S_TB);
            write(Lout, string'(" C = ")); write(Lout, C_TB);
            writeline(OUTPUT, Lout);
        end loop;
        wait;
    end process;
end Behavioral;
