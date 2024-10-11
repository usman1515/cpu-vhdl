import os
import random
import sys
from pathlib import Path

import cocotb
from cocotb.clock import Clock
from cocotb.runner import get_runner
from cocotb.triggers import Timer


@cocotb.test()
async def test_write_whole_mem(dut):
    """
    write random data sequentially in the entire memory
    """
    # clock generator
    c = Clock(dut.clk, 2, 'ns')
    await cocotb.start(c.start())

    for i in range(8):
        # set values to ports
        in_en = 1
        in_wr_en = 1
        in_sel_regA = 0x0
        in_sel_regB = 0x0
        in_sel_regD = i
        in_dataD = random.randint(0x0, 0xFFFF)

        # assign rand values to DUT IO
        dut.in_en.value = in_en
        dut.in_wr_en.value = in_wr_en
        dut.in_sel_regA.value = in_sel_regA
        dut.in_sel_regB.value = in_sel_regB
        dut.in_sel_regD.value = in_sel_regD
        dut.in_dataD.value = in_dataD

        # clk cycle delay
        await Timer(2, units='ns')

@cocotb.test()
async def test_read_whole_mem(dut):
    """
    read data sequentially from all mem locations
    """
    # clock generator
    c = Clock(dut.clk, 2, 'ns')
    await cocotb.start(c.start())

    for i in range(8):
        # set values to ports
        in_en = 1
        in_wr_en = 0
        in_sel_regA = i
        in_sel_regB = i
        in_sel_regD = 0x0

        # assign rand values to DUT IO
        dut.in_en.value = in_en
        dut.in_wr_en.value = in_wr_en
        dut.in_sel_regA.value = in_sel_regA
        dut.in_sel_regB.value = in_sel_regB
        dut.in_sel_regD.value = in_sel_regD

        # clk cycle delay
        await Timer(2, units='ns')

@cocotb.test()
async def test_rw_random(dut):
    """
    read/write data to/from random mem locations
    """
    # clock generator
    c = Clock(dut.clk, 2, 'ns')
    await cocotb.start(c.start())

    for i in range(20):
        # set values to ports
        in_en = random.randint(0x0, 0x1)
        in_wr_en = random.randint(0x0, 0x1)
        in_sel_regA = random.randint(0x0, 0x7)
        in_sel_regB = random.randint(0x0, 0x7)
        in_sel_regD = random.randint(0x0, 0x7)
        in_dataD = random.randint(0x0, 0xFFFF)

        # assign rand values to DUT IO
        dut.in_en.value = in_en
        dut.in_wr_en.value = in_wr_en
        dut.in_sel_regA.value = in_sel_regA
        dut.in_sel_regB.value = in_sel_regB
        dut.in_sel_regD.value = in_sel_regD
        dut.in_dataD.value = in_dataD

        # clk cycle delay
        await Timer(2, units='ns')
    pass

def simulation_runner():
    """
    simulate the reg_w16_d8 using the Python runner.
    This file can be run directly or via pytest discovery.
    """
    hdl_toplevel_lang = os.getenv('HDL_TOPLEVEL_LANG', 'vhdl')
    sim = os.getenv('SIM', 'ghdl')

    WaveformOptionVcd = '--vcd=wave_reg_w16_d8.vcd'

    # get project path
    proj_path = Path(__file__).resolve().parent.parent

    # rtl source/s
    vhdl_sources = []
    vhdl_sources = [proj_path / 'rtl' / 'reg_w16_d8.vhd']

    # get tb path
    sys.path.append(str(proj_path / 'tb'))

    runner = get_runner(sim)

    runner.build(vhdl_sources=vhdl_sources,
        hdl_toplevel='reg_w16_d8',
        always=True,
    )

    runner.test(hdl_toplevel='reg_w16_d8',
        test_module='test_reg_w16_d8',
        plusargs=[WaveformOptionVcd]
    )


if __name__ == '__main__':
    simulation_runner()
