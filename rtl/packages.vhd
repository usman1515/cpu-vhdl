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



package my_components is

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
            o_dataA : out std_logic_vector(15 downto 0);
            o_dataB : out std_logic_vector(15 downto 0)
        );
    end entity reg_w16_d8;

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

    entity ram_16x32 is
        port (
            clk : in std_logic;
            i_we : in std_logic;
            i_addr : in std_logic_vector(15 downto 0);
            i_data : in std_logic_vector(15 downto 0);
            o_data : out std_logic_vector(15 downto 0)
        );
    end entity ram_16x32;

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

    entity control_simple is
        port (
            i_clk : in std_logic;
            i_reset : in std_logic;
            o_state : out std_logic_vector(3 downto 0)
        );
    end entity control_simple;




end package my_components;

