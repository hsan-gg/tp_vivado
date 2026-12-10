library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;

library STD;
use STD.TEXTIO.ALL;

entity Half_ADD_TB is
end Half_ADD_TB;

architecture Behavioral of Half_ADD_TB is
    component Half_ADD is
        Port ( A : in  STD_LOGIC;
               B : in  STD_LOGIC;
               S : out STD_LOGIC;
               C : out STD_LOGIC);
    end component;

    signal A_TB : STD_LOGIC;
    signal B_TB : STD_LOGIC;
    signal S_TB : STD_LOGIC;
    signal C_TB : STD_LOGIC;
begin
    -- circuit sous test
    DUT : Half_ADD port map (A => A_TB, B => B_TB, S => S_TB, C => C_TB);

    -- stimuli
    stimulus : process
        file Finput : TEXT open READ_MODE is "C:/TP/Project_ADD/Project_ADD.sim/input_file.txt";
        variable current_read_line   : line;
        variable current_read_field1 : STD_LOGIC;
        variable current_read_field2 : STD_LOGIC;
        variable current_write_line  : line;
    begin
        while (not endfile(Finput)) loop
            readline(Finput, current_read_line);
            read(current_read_line, current_read_field1);
            read(current_read_line, current_read_field2);
            A_TB <= current_read_field1;
            B_TB <= current_read_field2;
            wait for 10 ns;
            write(current_write_line, string'("A = "));
            write(current_write_line, A_TB);
            write(current_write_line, string'(" B = "));
            write(current_write_line, B_TB);
            write(current_write_line, string'(" S = "));
            write(current_write_line, S_TB);
            write(current_write_line, string'(" C = "));
            write(current_write_line, C_TB);
            writeline(OUTPUT, current_write_line);
        end loop;
        wait;
    end process;
end Behavioral;
