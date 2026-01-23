----------------------------------------------------------------------------------
-- Design Name:
-- Module Name: reg_w16_d8 - Behavioral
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



entity reg_w16_d8 is
    port (
        clk : in std_logic;
        -- enable ports
        i_en : in std_logic;
        i_wr_en : in std_logic;
        -- reg select ports
        i_sel_regA : in std_logic_vector(2 downto 0);
        i_sel_regB : in std_logic_vector(2 downto 0);
        i_sel_regD : in std_logic_vector(2 downto 0);
        -- input data ports
        i_dataD : in std_logic_vector(15 downto 0);
        -- output data ports
        io_dataA : out std_logic_vector(15 downto 0);
        io_dataB : out std_logic_vector(15 downto 0)
    );
end entity reg_w16_d8;

architecture Behavioral of reg_w16_d8 is

    -- constants
    -- signals
    -- regsiter mem to store values
    type store_t is array (0 to 7) of std_logic_vector(15 downto 0);
    signal regs : store_t := (others => X"0000");

begin

    proc1: process(clk)
    begin
        if rising_edge(clk) then
            -- send data to output ports
            if (i_en = '1') then
                io_dataA <= regs(to_integer(unsigned(i_sel_regA)));
                io_dataB <= regs(to_integer(unsigned(i_sel_regB)));
                -- read data from input port
                if (i_wr_en = '1') then
                    regs(to_integer(unsigned(i_sel_regD))) <= i_dataD;
                end if;
            end if;
        end if;
    end process proc1;

end architecture Behavioral;

