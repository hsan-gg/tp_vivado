library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;
use STD.TEXTIO.ALL;

-- Testbench de Shift_reg_8x8 : une valeur du fichier par front, resultats ecrits dans un fichier
entity Shift_reg_8x8_TB is
end Shift_reg_8x8_TB;

architecture Behavioral of Shift_reg_8x8_TB is
    component Shift_reg_8x8 is
        Port ( CLK, Reset : in  STD_LOGIC;
               Din        : in  STD_LOGIC_VECTOR (7 downto 0);
               Dout0      : out STD_LOGIC_VECTOR (7 downto 0);
               Dout1      : out STD_LOGIC_VECTOR (7 downto 0);
               Dout2      : out STD_LOGIC_VECTOR (7 downto 0);
               Dout3      : out STD_LOGIC_VECTOR (7 downto 0));
    end component;

    constant clk_period : time := 20 ns;
    signal CLK_TB   : STD_LOGIC := '0';
    signal Reset_TB : STD_LOGIC := '0';
    signal Din_TB   : STD_LOGIC_VECTOR (7 downto 0) := (others => '0');
    signal Dout0_TB, Dout1_TB, Dout2_TB, Dout3_TB : STD_LOGIC_VECTOR (7 downto 0);
begin
    DUT : Shift_reg_8x8 port map (CLK => CLK_TB, Reset => Reset_TB, Din => Din_TB,
                                  Dout0 => Dout0_TB, Dout1 => Dout1_TB,
                                  Dout2 => Dout2_TB, Dout3 => Dout3_TB);

    -- horloge 20 ns
    clk : process
    begin
        wait for clk_period/2;
        CLK_TB <= not CLK_TB;
    end process;

    process
        file Fin  : TEXT open READ_MODE  is "C:/TP/Project_SHIFT/Project_SHIFT.sim/input_file.txt";
        file Fout : TEXT open WRITE_MODE is "C:/TP/Project_SHIFT/Project_SHIFT.sim/output_file.txt";
        variable Lin, Lout : line;
        variable v         : STD_LOGIC_VECTOR (7 downto 0);
    begin
        -- reset pendant 2 periodes
        Reset_TB <= '0';
        wait for 2*clk_period;
        Reset_TB <= '1';

        while not endfile(Fin) loop
            readline(Fin, Lin);
            read(Lin, v);
            Din_TB <= v;
            wait until rising_edge(CLK_TB);   -- le registre charge ici
            wait for 1 ns;                    -- laisser les sorties changer

            write(Lout, string'("Din = "));     write(Lout, Din_TB);
            write(Lout, string'(" Dout0 = "));  write(Lout, Dout0_TB);
            write(Lout, string'(" Dout1 = "));  write(Lout, Dout1_TB);
            write(Lout, string'(" Dout2 = "));  write(Lout, Dout2_TB);
            write(Lout, string'(" Dout3 = "));  write(Lout, Dout3_TB);
            writeline(Fout, Lout);
        end loop;
        wait;
    end process;
end Behavioral;
