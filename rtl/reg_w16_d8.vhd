library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
-- use IEEE.std_logic_unsigned.all;

entity reg_w16_d8 is
    port (
        clk : in std_logic;
        -- enable ports
        in_en : in std_logic;
        in_wr_en : in std_logic;
        -- reg select ports
        in_sel_regA : in std_logic_vector(2 downto 0);
        in_sel_regB : in std_logic_vector(2 downto 0);
        in_sel_regD : in std_logic_vector(2 downto 0);
        -- input data ports
        in_dataD : in std_logic_vector(15 downto 0);
        -- output data ports
        out_dataA : out std_logic_vector(15 downto 0);
        out_dataB : out std_logic_vector(15 downto 0)
    );
end entity reg_w16_d8;

architecture rtl of reg_w16_d8 is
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
            if (in_en = '1') then
                out_dataA <= regs(to_integer(unsigned(in_sel_regA)));
                out_dataB <= regs(to_integer(unsigned(in_sel_regB)));
                -- read data from input port
                if (in_wr_en = '1') then
                    regs(to_integer(unsigned(in_sel_regD))) <= in_dataD;
                end if;
            end if;
        end if;
    end process proc1;
    
    
end architecture rtl;
