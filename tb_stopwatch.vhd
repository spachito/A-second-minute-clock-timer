
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_stopwatch is
end tb_stopwatch;

architecture Behavioral of tb_stopwatch is
    signal clk : STD_LOGIC := '0';
    signal reset : STD_LOGIC := '0';
    signal start_stop : STD_LOGIC := '0';
    signal sel : STD_LOGIC := '0';
    signal output : STD_LOGIC_VECTOR(5 downto 0);

    constant CLK_PERIOD : time := 1 sec;
begin

    uut: entity work.stopwatch
        port map (
            clk => clk,
            reset => reset,
            start_stop => start_stop,
            sel => sel,
            output => output
        );

    clk <= not clk after CLK_PERIOD/2;

    process
    begin
        reset <= '1';
        wait for 2 sec;
        reset <= '0';

        start_stop <= '1';
        wait for 1 sec;
        start_stop <= '0';

        wait for 10 sec;

        sel <= '1';
        wait for 5 sec;

        start_stop <= '1';
        wait for 1 sec;
        start_stop <= '0';

        wait for 5 sec;
        wait;
    end process;

end Behavioral;
