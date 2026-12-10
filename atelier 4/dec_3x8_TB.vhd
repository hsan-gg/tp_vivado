library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use STD.TEXTIO.ALL;

-- Testbench de Dec_3x8 : lit G et e_in dans un fichier, ecrit G, e_in, s_out dans un autre
entity dec_3x8_TB is
end dec_3x8_TB;

architecture Behavioral of dec_3x8_TB is
    component Dec_3x8 is
        Port ( G     : in  STD_LOGIC;
               e_in  : in  STD_LOGIC_VECTOR (2 downto 0);
               s_out : out STD_LOGIC_VECTOR (7 downto 0));
    end component;

    signal G_TB     : STD_LOGIC;
    signal e_in_TB  : STD_LOGIC_VECTOR (2 downto 0);
    signal s_out_TB : STD_LOGIC_VECTOR (7 downto 0);
begin
    dec_3_8 : Dec_3x8 port map (G => G_TB, e_in => e_in_TB, s_out => s_out_TB);

    process
        file Fin  : TEXT open READ_MODE  is "C:/TP/Project_DEC/Project_DEC.sim/input.txt";
        file Fout : TEXT open WRITE_MODE is "C:/TP/Project_DEC/Project_DEC.sim/output.txt";
        variable Lin, Lout : line;
        variable vg        : STD_LOGIC;
        variable ve        : STD_LOGIC_VECTOR (2 downto 0);
    begin
        while not endfile(Fin) loop
            -- lire une ligne "G EEE"
            readline(Fin, Lin);
            read(Lin, vg);
            read(Lin, ve);
            G_TB    <= vg;
            e_in_TB <= ve;
            wait for 10 ns;

            -- ecrire "G = . e_in = ... s_out = ........"
            write(Lout, string'("G = "));       write(Lout, G_TB);
            write(Lout, string'(" e_in = "));   write(Lout, e_in_TB);
            write(Lout, string'(" s_out = "));  write(Lout, s_out_TB);
            writeline(Fout, Lout);
        end loop;
        wait;
    end process;
end Behavioral;
