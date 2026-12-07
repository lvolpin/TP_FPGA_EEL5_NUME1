library ieee;
use ieee.std_logic_1164.all;

-- Synchroniseur a deux bascules D en serie (etape 4).
-- La premiere bascule echantillonne l'entree asynchrone i,
-- la seconde recopie la premiere : o est synchrone de clk.

entity sync is
    port ( rst : in  std_logic;
           clk : in  std_logic;
           i   : in  std_logic;
           o   : out std_logic);
end sync;

architecture behavioral of sync is

signal ff1, ff2 : std_logic;

begin

process(rst, clk)
begin
    if rst = '1' then
        ff1 <= '0';
        ff2 <= '0';
    elsif rising_edge(clk) then
        ff1 <= i;
        ff2 <= ff1;
    end if;
end process;

o <= ff2;

end behavioral;
