library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use STD.TEXTIO.ALL;

-- Testbench de mult_2x4 : lit A et B dans un fichier, ecrit A, B, P dans un autre
entity mult_2x4_TB is
end mult_2x4_TB;

architecture Behavioral of mult_2x4_TB is
    component mult_2x4 is
        generic (N : INTEGER := 2);
        Port ( A : in  STD_LOGIC_VECTOR (N-1 downto 0);
               B : in  STD_LOGIC_VECTOR (N-1 downto 0);
               P : out STD_LOGIC_VECTOR (2*N-1 downto 0));
    end component;

    signal A_TB, B_TB : STD_LOGIC_VECTOR (1 downto 0);
    signal P_TB       : STD_LOGIC_VECTOR (3 downto 0);
begin
    DUT : mult_2x4 generic map (N => 2)
                   port map (A => A_TB, B => B_TB, P => P_TB);

    process
        file Fin  : TEXT open READ_MODE  is "C:/TP/Project_MULT/Project_MULT.sim/input_file.txt";
        file Fout : TEXT open WRITE_MODE is "C:/TP/Project_MULT/Project_MULT.sim/ouput_file.txt";
        variable Lin, Lout : line;
        variable va, vb    : STD_LOGIC_VECTOR (1 downto 0);
    begin
        while not endfile(Fin) loop
            -- lire une ligne "AA BB"
            readline(Fin, Lin);
            read(Lin, va);
            read(Lin, vb);
            A_TB <= va;
            B_TB <= vb;
            wait for 10 ns;

            -- ecrire "A = .. B = .. P = ...."
            write(Lout, string'("A = "));  write(Lout, A_TB);
            write(Lout, string'(" B = ")); write(Lout, B_TB);
            write(Lout, string'(" P = ")); write(Lout, P_TB);
            writeline(Fout, Lout);
        end loop;
        wait;
    end process;
end Behavioral;
