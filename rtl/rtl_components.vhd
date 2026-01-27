----------------------------------------------------------------------------------
-- Design Name:
-- Module Name: rtl_components - Behavioral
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

library UNISIM;
use UNISIM.VComponents.all;
library UNIMACRO;
use UNIMACRO.vcomponents.all;



package rtl_components is

    component alu is
        Port (
            I_clk : in  STD_LOGIC;
            I_en : in  STD_LOGIC;
            I_dataA : in  STD_LOGIC_VECTOR (15 downto 0);
            I_dataB : in  STD_LOGIC_VECTOR (15 downto 0);
            I_dataDwe : in STD_LOGIC;
            I_aluop : in  STD_LOGIC_VECTOR (4 downto 0);
            I_PC : in STD_LOGIC_VECTOR (15 downto 0);
            I_dataIMM : in  STD_LOGIC_VECTOR (15 downto 0);
            O_dataResult : out  STD_LOGIC_VECTOR (15 downto 0);
            O_dataWriteReg : out STD_LOGIC;
            O_shouldBranch : out STD_LOGIC;
            I_idata: in STD_LOGIC_VECTOR(15 downto 0); -- interrupt register data
            I_set_idata:in STD_LOGIC;                  -- set interrup register data
            I_set_irpc: in STD_LOGIC;                  -- set interrupt return pc
            O_int_enabled: out STD_LOGIC;
            O_memMode : out STD_LOGIC
        );
    end component alu;

    component control_unit is
        Port (
            I_clk : in  STD_LOGIC;
            I_reset : in  STD_LOGIC;
            I_aluop : in  STD_LOGIC_VECTOR (4 downto 0);

            -- interrupts
            I_int_enabled: in std_logic;
            I_int: in STD_LOGIC;
            O_int_ack: out STD_LOGIC;
            I_int_mem_data: in STD_LOGIC_VECTOR(15 downto 0); -- mem bus in (before controller)
            O_idata: out STD_LOGIC_VECTOR(15 downto 0);
            O_set_idata:out STD_LOGIC;
            O_set_ipc: out STD_LOGIC;
            O_set_irpc: out STD_LOGIC;

            -- mem controller state and control
            I_ready: in STD_LOGIC;
            O_execute: out STD_LOGIC;
            I_dataReady: in STD_LOGIC;

            O_state : out  STD_LOGIC_VECTOR (6 downto 0)
        );
    end component control_unit;

    component decoder is
        port (
            I_clk : in  STD_LOGIC;
            I_en : in  STD_LOGIC;
            I_dataInst : in  STD_LOGIC_VECTOR (15 downto 0); -- Instruction to be decoded
            O_selA : out  STD_LOGIC_VECTOR (2 downto 0);     -- Selection out for regA
            O_selB : out  STD_LOGIC_VECTOR (2 downto 0);     -- Selection out for regB
            O_selD : out  STD_LOGIC_VECTOR (2 downto 0);     -- Selection out for regD
            O_dataIMM : out  STD_LOGIC_VECTOR (15 downto 0); -- Immediate value out
            O_regDwe : out  STD_LOGIC;                       -- RegD wrtite enable
            O_aluop : out  STD_LOGIC_VECTOR (4 downto 0)     -- ALU opcode
        );
    end component decoder;

    component mem_controller is
        Port (
            I_clk : in  STD_LOGIC;
            I_reset : in STD_LOGIC;

            O_ready : out STD_LOGIC;
            I_execute: in STD_LOGIC;
            I_dataWe : in  STD_LOGIC;
            I_address : in  STD_LOGIC_VECTOR (15 downto 0);
            I_data : in  STD_LOGIC_VECTOR (15 downto 0);
            I_dataByteEn : in STD_LOGIC_VECTOR(1 downto 0);
            O_data : out  STD_LOGIC_VECTOR (15 downto 0);
            O_dataReady: out STD_LOGIC;

            MEM_I_ready: in STD_LOGIC;
            MEM_O_cmd: out STD_LOGIC;
            MEM_O_we : out  STD_LOGIC;
            MEM_O_byteEnable : out STD_LOGIC_VECTOR (1 downto 0);
            MEM_O_addr : out  STD_LOGIC_VECTOR (15 downto 0);
            MEM_O_data : out  STD_LOGIC_VECTOR (15 downto 0);
            MEM_I_data : in  STD_LOGIC_VECTOR (15 downto 0);
            MEM_I_dataReady : in STD_LOGIC
        );
    end component mem_controller;

    component pc_unit is
        Port (
            I_clk : in  STD_LOGIC;
            I_nPC : in  STD_LOGIC_VECTOR (15 downto 0);
            I_nPCop : in  STD_LOGIC_VECTOR (1 downto 0);
            I_intVec: in STD_LOGIC;
            O_PC : out  STD_LOGIC_VECTOR (15 downto 0)
        );
    end component pc_unit;

    component reg_w16_d8 is
        Port (
            I_clk : in  STD_LOGIC;
            I_en: in STD_LOGIC;
            I_dataD : in  STD_LOGIC_VECTOR (15 downto 0); -- Data to write to regD
            I_selA : in  STD_LOGIC_VECTOR (2 downto 0);   -- Select line for regA
            I_selB : in  STD_LOGIC_VECTOR (2 downto 0);   -- Select line for regB
            I_selD : in  STD_LOGIC_VECTOR (2 downto 0);   -- Select line for regD
            I_we : in  STD_LOGIC;                         -- Write enable for regD
            O_dataA : out  STD_LOGIC_VECTOR (15 downto 0);-- regA data out
            O_dataB : out  STD_LOGIC_VECTOR (15 downto 0) -- regB data out
        );
    end component reg_w16_d8;


end package rtl_components;

