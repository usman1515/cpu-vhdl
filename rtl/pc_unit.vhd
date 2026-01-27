----------------------------------------------------------------------------------
-- Design Name:
-- Module Name: pc_unit - Behavioral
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



entity pc_unit is
    port (
        clk : in STD_LOGIC;
        i_npc : in STD_LOGIC_VECTOR(15 downto 0);
        i_npcop : in STD_LOGIC_VECTOR(1 downto 0);
        o_pc : out STD_LOGIC_VECTOR(15 downto 0)
    );
end entity pc_unit;

architecture Behavioral of pc_unit is

    signal current_pc : std_logic_vector(15 downto 0) := (others => '0');

begin

    proc1: process(clk)
    begin
        if rising_edge(clk) then
            case i_npcop is
                when PCU_OP_NOP =>      -- NOP, keep PC the same/halt
                when PCU_OP_INC =>      -- increment
                    current_pc <= std_logic_vector(unsigned(current_pc) + 1);
                when PCU_OP_ASSIGN =>   -- set from external input
                    current_pc <= i_npc;
                when PCU_OP_RESET =>    -- Reset
                    current_pc <= (others => '0');
                when others =>
            end case;
        end if;
    end process proc1;

    o_pc <= current_pc;

end architecture Behavioral;
