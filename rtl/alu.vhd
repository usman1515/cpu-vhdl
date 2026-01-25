----------------------------------------------------------------------------------
-- Design Name:
-- Module Name: alu - Behavioral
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
library work;
use work.tpu_constants.all;



entity alu is
    port (
        clk : in std_logic;
        i_en : in std_logic;
        i_data_a : in std_logic_vector(15 downto 0);
        i_data_b : in std_logic_vector(15 downto 0);
        i_data_dwe : in std_logic;
        i_alu_op : in std_logic_vector(4 downto 0);
        i_pc : in std_logic_vector(15 downto 0);
        i_data_imm : in std_logic_vector(15 downto 0);
        o_data_result : out std_logic_vector(15 downto 0);
        o_data_write_reg : out std_logic;
        o_should_branch : out std_logic
    );
end entity alu;

architecture Behavioral of alu is

    -- The internal register for results of operations. 16 bit + carry/overflow
    signal s_result: std_logic_vector(17 downto 0) := (others => '0');
    signal s_should_branch: std_logic := '0';

begin

    proc1: process(clk)
    begin
        if rising_edge(clk) then
            if i_en = '1' then
                o_data_write_reg <= i_data_dwe;

                case i_alu_op(4 downto 1) is
                    when OPCODE_ADD =>
                        if i_alu_op(0) = '1' then
                            s_result(16 downto 0) <= std_logic_vector(signed(i_data_a(15) & i_data_a) + signed( i_data_b(15) & i_data_b));
                        else
                            s_result(16 downto 0) <= std_logic_vector(unsigned('0' & i_data_a) + unsigned( '0' & i_data_b));
                        end if;
                        s_should_branch <= '0';

                    when OPCODE_OR =>
                        s_result(15 downto 0) <= i_data_a or i_data_b;
                        s_should_branch <= '0';

                    when OPCODE_LOAD =>
                        if i_alu_op(0) = '0' then
                            s_result(15 downto 0) <= i_data_imm(7 downto 0) & X"00";
                        else
                            s_result(15 downto 0) <= X"00" & i_data_imm(7 downto 0);
                        end if;
                        s_should_branch <= '0';

                    when OPCODE_CMP =>
                        s_result(CMP_BIT_EQ) <= '1' when i_data_a = i_data_b else '0';
                        s_result(CMP_BIT_AZ) <= '1' when i_data_a = x"0000" else '0';
                        s_result(CMP_BIT_BZ) <= '1' when i_data_b = x"0000" else '0';
                        if i_alu_op(0) = '0' then
                            s_result(CMP_BIT_AGB) <= '1' when unsigned(i_data_a) > unsigned(i_data_b) else '0';
                            s_result(CMP_BIT_ALB) <= '1' when unsigned(i_data_a) < unsigned(i_data_b) else '0';
                        else
                            s_result(CMP_BIT_AGB) <= '1' when signed(i_data_a) > signed(i_data_b) else '0';
                            s_result(CMP_BIT_ALB) <= '1' when signed(i_data_a) < signed(i_data_b) else '0';
                        end if;
                        s_result(15) <= '0';
                        s_result(9 downto 0) <= "0000000000";
                        s_should_branch <= '0';

                    when OPCODE_SHL =>
                        s_result(15 downto 0) <= std_logic_vector(shift_left(unsigned(i_data_a), to_integer(unsigned(i_data_b(3 downto 0)))));
                        s_should_branch <= '0';

                    when OPCODE_JUMPEQ =>
                        -- set branch target regardless
                        s_result(15 downto 0) <= i_data_b;
                        -- the condition to jump is based on alu_op(0) and dataimm(1 downto 0);
                        case (i_alu_op(0) & i_data_imm(1 downto 0)) is
                            when CJF_EQ =>  s_should_branch <= i_data_a(CMP_BIT_EQ);
                            when CJF_AZ =>  s_should_branch <= i_data_a(CMP_BIT_AZ);
                            when CJF_BZ =>  s_should_branch <= i_data_a(CMP_BIT_BZ);
                            when CJF_ANZ => s_should_branch <= not i_data_a(CMP_BIT_AZ);
                            when CJF_BNZ => s_should_branch <= not i_data_a(CMP_BIT_BZ);
                            when CJF_AGB => s_should_branch <= i_data_a(CMP_BIT_AGB);
                            when CJF_ALB => s_should_branch <= i_data_a(CMP_BIT_ALB);
                            when others =>  s_should_branch <= '0';
                        end case;

                    when others =>
                        s_result <= "00" & x"fefe";
                end case;
            end if;
        end if;
    end process proc1;

    o_data_result <= s_result(15 downto 0);
    o_should_branch <= s_should_branch;

end architecture Behavioral;

