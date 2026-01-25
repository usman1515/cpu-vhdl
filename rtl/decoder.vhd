----------------------------------------------------------------------------------
-- Design Name:
-- Module Name: decoder - Behavioral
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



entity decoder is
    port (
        clk : in std_logic;
        i_data_inst : in std_logic_vector(15 downto 0);
        i_en : in std_logic;
        o_selA : out std_logic_vector(2 downto 0);
        o_selB : out std_logic_vector(2 downto 0);
        o_selD : out std_logic_vector(2 downto 0);
        o_data_imm : out std_logic_vector(15 downto 0);
        o_reg_dwe : out std_logic;
        o_aluop : out std_logic_vector(4 downto 0)
    );
end entity decoder;

architecture Behavioral of decoder is

begin

    proc1: process(clk)
    begin
        if rising_edge(clk) then
            if i_en = '1' then
                o_selA <= i_data_inst(7 downto 5);
                o_selB <= i_data_inst(4 downto 2);
                o_selD <= i_data_inst(11 downto 9);
                o_data_imm <= i_data_inst(7 downto 0) & i_data_inst(7 downto 0);
                o_aluop <= i_data_inst(15 downto 12) & i_data_inst(8);

                case i_data_inst(15 downto 12) is
                    when "0111" => o_reg_dwe <= '0'; -- WRITE
                    when "1100" => o_reg_dwe <= '0'; -- JUMP
                    when "1101" => o_reg_dwe <= '0'; -- JUMPEQ
                    when others => o_reg_dwe <= '1';
                end case;
            end if;
        end if;
    end process proc1;

end architecture Behavioral;

