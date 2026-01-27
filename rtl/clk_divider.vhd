----------------------------------------------------------------------------------
-- Design Name:
-- Module Name: clk_divider - Behavioral
-- Project Name:
-- Target Devices: Basys3
-- Tool Versions: 2025.1
-- Description:
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
----------------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;



entity clk_divider is
    port (
        clk : in std_logic;
        rst : in std_logic;
        o_clk : out std_logic
    );
end entity clk_divider;

architecture Behavioral of clk_divider is

    constant DIV_COUNT : natural := 50_000_000 - 1;

    signal curr_count : unsigned(25 downto 0) := (others => '0');
    signal clk_reg : std_logic := '0';

begin

    proc1: process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                curr_count <= (others => '0');
                clk_reg <= '0';
            elsif curr_count = DIV_COUNT then
                curr_count <= (others => '0');
                clk_reg <= not clk_reg;
            else
                curr_count <= curr_count + 1;
            end if;
        end if;
    end process proc1;

    o_clk <= clk_reg;

end architecture Behavioral;

