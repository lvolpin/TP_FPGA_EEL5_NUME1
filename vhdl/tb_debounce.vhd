library ieee;
use ieee.std_logic_1164.all;

-- Testbench de debounce (etape 4), avec STABLE_CYCLES = 5.
-- Deux appuis avec rebonds a l'appui et au relachement, a des instants
-- sans lien avec l'horloge. Lancer : run 2 us

entity tb_debounce is
end tb_debounce;

architecture behavioral of tb_debounce is

constant T : time := 10 ns;
signal clk : std_logic := '0';
signal rst : std_logic := '1';
signal i   : std_logic := '0';
signal o   : std_logic;

begin

clk <= not clk after T/2;

uut : entity work.debounce generic map ( STABLE_CYCLES => 5 )
                           port map ( rst => rst, clk => clk, i => i, o => o );

process
    -- un appui : rebonds, appui stable, rebonds, bouton relache
    procedure appui is
    begin
        i <= '1'; wait for 33 ns; i <= '0'; wait for 14 ns;  -- rebonds
        i <= '1'; wait for 27 ns; i <= '0'; wait for 9 ns;
        i <= '1'; wait for 300 ns;                            -- appui stable
        i <= '0'; wait for 32 ns; i <= '1'; wait for 18 ns;  -- rebonds
        i <= '0'; wait for 26 ns; i <= '1'; wait for 11 ns;
        i <= '0'; wait for 400 ns;                            -- relache
    end procedure;
begin
    wait for 52 ns;
    rst <= '0';
    appui;
    appui;
    wait;
end process;

end behavioral;
