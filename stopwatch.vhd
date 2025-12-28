
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity stopwatch is
    Port (
        clk     : in  STD_LOGIC;
        reset   : in  STD_LOGIC;
        start_stop : in STD_LOGIC;
        sel     : in  STD_LOGIC;
        output  : out STD_LOGIC_VECTOR (5 downto 0)
    );
end stopwatch;

architecture Behavioral of stopwatch is
    signal sec_cnt : unsigned(5 downto 0) := (others => '0');
    signal min_cnt : unsigned(5 downto 0) := (others => '0');
    signal running : STD_LOGIC := '0';
    signal ss_prev : STD_LOGIC := '0';
begin

    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                sec_cnt <= (others => '0');
                min_cnt <= (others => '0');
                running <= '0';
            else
                if start_stop = '1' and ss_prev = '0' then
                    running <= not running;
                end if;

                if running = '1' then
                    if sec_cnt = 59 then
                        sec_cnt <= (others => '0');
                        if min_cnt = 59 then
                            min_cnt <= (others => '0');
                        else
                            min_cnt <= min_cnt + 1;
                        end if;
                    else
                        sec_cnt <= sec_cnt + 1;
                    end if;
                end if;
            end if;
            ss_prev <= start_stop;
        end if;
    end process;

    output <= std_logic_vector(sec_cnt) when sel = '0' else
              std_logic_vector(min_cnt);

end Behavioral;
