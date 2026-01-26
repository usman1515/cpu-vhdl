----------------------------------------------------------------------------------
-- Design Name:
-- Module Name: control_simple - Behavioral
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



entity control_simple is
    port (
        i_clk : in std_logic;
        i_reset : in std_logic;
        o_state : out std_logic_vector (3 downto 0)
    );
end entity control_simple;

architecture Behavioral of control_simple is

    type t_state is (DECODE, REG_READ, ALU, REG_WRITE);
    signal next_state : t_state := DECODE;

begin

    proc1: process(clk)
    begin
        if rising_edge(clk) then
            if i_reset = '1' then
                next_state <= DECODE;
            else
                case next_state is
                    when DECODE =>      next_state <= REG_READ;
                    when REG_READ =>    next_state <= ALU;
                    when ALU =>         next_state <= REG_WRITE;
                    when REG_WRITE =>   next_state <= DECODE;
                    when others =>      next_state <= DECODE;
                end case;
            end if;
        end if;
    end process proc1;

    o_state <= next_state;

end architecture Behavioral;

