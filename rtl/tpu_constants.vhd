----------------------------------------------------------------------------------
-- Design Name:
-- Module Name: tpu_constants - Behavioral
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



package tpu_constants is

    -- opcodes
    constant OPCODE_ADD:    std_logic_vector(3 downto 0) :=  "0000";
    -- constant OPCODE_SUB:    std_logic_vector(3 downto 0) :=  "0001";
    constant OPCODE_OR:     std_logic_vector(3 downto 0) :=  "0010";
    -- constant OPCODE_XOR:    std_logic_vector(3 downto 0) :=  "0011";
    -- constant OPCODE_AND:    std_logic_vector(3 downto 0) :=  "0100";
    -- constant OPCODE_NOT:    std_logic_vector(3 downto 0) :=  "0101";
    -- constant OPCODE_READ:   std_logic_vector(3 downto 0) :=  "0110";
    -- constant OPCODE_WRITE:  std_logic_vector(3 downto 0) :=  "0111";
    constant OPCODE_LOAD:   std_logic_vector(3 downto 0) :=  "1000";
    constant OPCODE_CMP:    std_logic_vector(3 downto 0) :=  "1001";
    constant OPCODE_SHL:    std_logic_vector(3 downto 0) :=  "1010";
    -- constant OPCODE_SHR:    std_logic_vector(3 downto 0) :=  "1011";
    -- constant OPCODE_JUMP:   std_logic_vector(3 downto 0) :=  "1100";
    constant OPCODE_JUMPEQ: std_logic_vector(3 downto 0) :=  "1101";
    -- constant OPCODE_SPEC:   std_logic_vector(3 downto 0) :=  "1110";
    -- constant OPCODE_RES2:   std_logic_vector(3 downto 0) :=  "1111";

    -- conditional jump flags
    constant CJF_EQ:    std_logic_vector(2 downto 0):= "000";
    constant CJF_AZ:    std_logic_vector(2 downto 0):= "001";
    constant CJF_BZ:    std_logic_vector(2 downto 0):= "010";
    constant CJF_ANZ:   std_logic_vector(2 downto 0):= "011";
    constant CJF_BNZ:   std_logic_vector(2 downto 0):= "100";
    constant CJF_AGB:   std_logic_vector(2 downto 0):= "101";
    constant CJF_ALB:   std_logic_vector(2 downto 0):= "110";

    -- cmp output bits
    constant CMP_BIT_EQ:    integer := 14;
    constant CMP_BIT_AGB:   integer := 13;
    constant CMP_BIT_ALB:   integer := 12;
    constant CMP_BIT_AZ:    integer := 11;
    constant CMP_BIT_BZ:    integer := 10;

    -- PC unit opcodes
    constant PCU_OP_NOP:    std_logic_vector(1 downto 0):= "00";
    constant PCU_OP_INC:    std_logic_vector(1 downto 0):= "01";
    constant PCU_OP_ASSIGN: std_logic_vector(1 downto 0):= "10";
    constant PCU_OP_RESET:  std_logic_vector(1 downto 0):= "11";


end package tpu_constants;
