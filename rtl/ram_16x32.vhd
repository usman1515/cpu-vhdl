----------------------------------------------------------------------------------
-- Design Name:
-- Module Name: ram_16x32 - Behavioral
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



entity ram_16x32 is
    port (
        i_clk : in std_logic;
        i_we : in std_logic;
        i_addr : in std_logic_vector(15 downto 0);
        i_data : in std_logic_vector(15 downto 0);
        o_data : out std_logic_vector(15 downto 0)
    );
end entity ram_16x32;

architecture Behavioral of ram_16x32 is

    type store_t is array (0 to 31) of std_logic_vector(15 downto 0);
    signal mem_ram: store_t := (others => X"0000");

begin

    proc1: process(clk)
    begin
        if rising_edge(clk) then
            if i_we = '1' then
                mem_ram(to_integer(unsigned(i_addr(5 downto 0)))) <= i_data;
            else
                o_data <= mem_ram(to_integer(unsigned(i_addr(5 downto 0))));
            end if;
        end if;
    end process proc1;

end architecture Behavioral;

