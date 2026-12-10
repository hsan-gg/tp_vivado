library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use STD.TEXTIO.ALL;

-- Testbench de rca_4bit : lit A et B dans un fichier, ecrit A, B, S dans un autre
entity rca_4bit_TB is
end rca_4bit_TB;

architecture Behavioral of rca_4bit_TB is
    component rca_4bit is
        generic (N : INTEGER := 4);
        Port ( A : in  STD_LOGIC_VECTOR (N-1 downto 0);
               B : in  STD_LOGIC_VECTOR (N-1 downto 0);
               S : out STD_LOGIC_VECTOR (N downto 0));
    end component;

    signal A_TB, B_TB : STD_LOGIC_VECTOR (3 downto 0);
    signal S_TB       : STD_LOGIC_VECTOR (4 downto 0);
begin
    DUT : rca_4bit generic map (N => 4)
                   port map (A => A_TB, B => B_TB, S => S_TB);

    process
        file Fin  : TEXT open READ_MODE  is "C:/TP/Project_ADD/Project_ADD.sim/input_file.txt";
        file Fout : TEXT open WRITE_MODE is "C:/TP/Project_ADD/Project_ADD.sim/ouput_file.txt";
        variable Lin, Lout : line;
        variable va, vb    : STD_LOGIC_VECTOR (3 downto 0);
    begin
        while not endfile(Fin) loop
            -- lire une ligne "AAAA BBBB"
            readline(Fin, Lin);
            read(Lin, va);
            read(Lin, vb);
            A_TB <= va;
            B_TB <= vb;
            wait for 10 ns;

            -- ecrire "A = .... B = .... S = ....."
            write(Lout, string'("A = "));  write(Lout, A_TB);
            write(Lout, string'(" B = ")); write(Lout, B_TB);
            write(Lout, string'(" S = ")); write(Lout, S_TB);
            writeline(Fout, Lout);
        end loop;
        wait;
    end process;
end Behavioral;
