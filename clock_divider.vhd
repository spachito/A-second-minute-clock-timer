
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity clock_divider is
    generic (
        DIVISOR : integer := 50000000
    );
    Port (
        clk_in  : in  STD_LOGIC;
        reset   : in  STD_LOGIC;
        clk_out : out STD_LOGIC
    );
end clock_divider;

architecture Behavioral of clock_divider is
    signal counter : integer range 0 to DIVISOR := 0;
    signal clk_reg : STD_LOGIC := '0';
begin
    process(clk_in)
    begin
        if rising_edge(clk_in) then
            if reset = '1' then
                counter <= 0;
                clk_reg <= '0';
            else
                if counter = DIVISOR-1 then
                    counter <= 0;
                    clk_reg <= not clk_reg;
                else
                    counter <= counter + 1;
                end if;
            end if;
        end if;
    end process;
    clk_out <= clk_reg;
end Behavioral;
