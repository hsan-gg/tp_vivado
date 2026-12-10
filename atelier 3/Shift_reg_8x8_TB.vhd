library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;

library STD;
use STD.TEXTIO.ALL;

entity Shift_reg_8x8_TB is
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

    constant clk_period : time := 20 ns;
    signal CLK_TB   : STD_LOGIC := '0';
    signal Reset_TB : STD_LOGIC := '0';
    signal Din_TB   : STD_LOGIC_VECTOR (7 downto 0) := (others => '0');
    signal Dout0_TB, Dout1_TB, Dout2_TB, Dout3_TB : STD_LOGIC_VECTOR (7 downto 0);
begin
    DUT : Shift_reg_8x8 port map (CLK => CLK_TB, Reset => Reset_TB, Din => Din_TB,
                                  Dout0 => Dout0_TB, Dout1 => Dout1_TB,
                                  Dout2 => Dout2_TB, Dout3 => Dout3_TB);

    clk : process
    begin
        wait for clk_period/2;
        CLK_TB <= not CLK_TB;
    end process;

    stimulus : process
        file Finput  : TEXT open READ_MODE  is "C:/TP/Project_SHIFT/Project_SHIFT.sim/input_file.txt";
        file Foutput : TEXT open WRITE_MODE is "C:/TP/Project_SHIFT/Project_SHIFT.sim/output_file.txt";
        variable current_read_line  : line;
        variable current_read_field : STD_LOGIC_VECTOR (7 downto 0);
        variable current_write_line : line;
    begin
        Reset_TB <= '0';                          -- reset actif pendant 2 periodes d'horloge
        wait for 2*clk_period;
        Reset_TB <= '1';
        while (not endfile(Finput)) loop
            readline(Finput, current_read_line);
            read(current_read_line, current_read_field);
            Din_TB <= current_read_field;
            wait until (CLK_TB'event and CLK_TB = '1');   -- le registre charge ici
            wait for 1 ns;                                -- laisser les sorties se stabiliser
            write(current_write_line, string'("Din = "));
            write(current_write_line, Din_TB);
            write(current_write_line, string'(" Dout0 = "));
            write(current_write_line, Dout0_TB);
            write(current_write_line, string'(" Dout1 = "));
            write(current_write_line, Dout1_TB);
            write(current_write_line, string'(" Dout2 = "));
            write(current_write_line, Dout2_TB);
            write(current_write_line, string'(" Dout3 = "));
            write(current_write_line, Dout3_TB);
            writeline(Foutput, current_write_line);
        end loop;
        wait;
    end process;
end Behavioral;
