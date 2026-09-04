import cocotb
from cocotb.triggers import Timer


@cocotb.test()
async def test_beam_patterns(dut):
    """Test each beam-pattern selection."""

    dut._log.info("Testing beam controller patterns")

    dut.ena.value = 1
    dut.clk.value = 0
    dut.rst_n.value = 1
    dut.uio_in.value = 0

    test_cases = [
        (0b00, 0b00000001),
        (0b01, 0b00000010),
        (0b10, 0b00000100),
        (0b11, 0b00001000),
    ]

    for beam_mode, expected_output in test_cases:
        dut.ui_in.value = beam_mode
        await Timer(1, units="us")

        assert dut.uo_out.value.integer == expected_output, (
            f"Mode {beam_mode:02b}: expected "
            f"{expected_output:08b}, got "
            f"{dut.uo_out.value.integer:08b}"
        )

    assert dut.uio_out.value.integer == 0
    assert dut.uio_oe.value.integer == 0
