library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;

library STD;
use STD.TEXTIO.ALL;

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

    stimulus : process
        file Finput  : TEXT open READ_MODE  is "C:/TP/Project_DEC/Project_DEC.sim/input.txt";
        file Foutput : TEXT open WRITE_MODE is "C:/TP/Project_DEC/Project_DEC.sim/output.txt";
        variable current_read_line   : line;
        variable current_read_field1 : STD_LOGIC;
        variable current_read_field2 : STD_LOGIC_VECTOR (2 downto 0);
        variable current_write_line  : line;
    begin
        while (not endfile(Finput)) loop
            readline(Finput, current_read_line);
            read(current_read_line, current_read_field1);
            read(current_read_line, current_read_field2);
            G_TB    <= current_read_field1;
            e_in_TB <= current_read_field2;
            wait for 10 ns;
            write(current_write_line, string'("G = "));
            write(current_write_line, G_TB);
            write(current_write_line, string'(" e_in = "));
            write(current_write_line, e_in_TB);
            write(current_write_line, string'(" s_out = "));
            write(current_write_line, s_out_TB);
            writeline(Foutput, current_write_line);
        end loop;
        wait;
    end process;
end Behavioral;
