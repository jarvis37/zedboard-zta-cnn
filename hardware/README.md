# ZedBoard Rev F / ZTA RV32
Vivado and Vitis 2025.2. Derived from ztachip 9105199fe7eb87e0a306cd71fb2f3adaab7ce0a8. Four PCOREs, no FPU. The RISC-V reset vector is 0x10000 in the upper 256 MiB DDR mapping. Zynq PS provides DDR via HP0. ARM is halted for this lab test.

## Verified on board
test.log confirms DDR and all 21 hashes. dma.log verifies the four PCORE vector kernel, 512 increments and 512 guard bytes. Both cnn-final.log and hybrid-final.log have zero mismatches across all ten uint8 scores for each of ten images. These are reference comparisons, not dataset accuracy.
The original accelerator had a 128-bit internal bus without a matching path to 64-bit external DDR. INTERNAL_BUS_LOG2_WIDTH is now 3. The first kernel in SW/apps/test/kernels/first.p and first.m computes the 27 products and accumulation per first-layer output. Firmware splits inputs into two nibbles to avoid 16-bit saturation. Maximum positive and negative weight sums are 756 and 753, so each partial magnitude is at most 11340. RV32 combines the partial sums, adds bias, requantizes and runs the remaining layers. This is specific to the included model.
One run per mode timed by XSDB polling every 50 ms from releasing RV32 until completion, excluding programming and loading. Ten images took 37.228 s hybrid and 37.663 s on RV32 alone. No statistically established speedup.
The 80/160 MHz design meets timing with the debug crossing constraints in close.tcl. Setup slack 0.000 ns and hold 0.034 ns. Review CDC and DRC reports before reuse.

## Reproduce
Use only on the idle JTAG-booted board identified in testboard.tcl. Each run resets the system and overwrites volatile FPGA and DDR state. No flash or SD writes. From this directory with Vitis XSDB run
    xsdb.bat testboard.tcl test
    xsdb.bat testboard.tcl cnn
    xsdb.bat testboard.tcl dma
    xsdb.bat timed.tcl cnn
    xsdb.bat timed.tcl hybrid
Use the timed script to reproduce the score comparison timings. Power cycling clears the configuration.
Run python reference.py from here with NumPy to verify the included payload and regenerate layers and hashes. Firmware build scripts run inside firmware with local Xilinx paths. Generated kernel files are included. pack.py requires the original local assets. For a fresh hardware build in an empty project directory containing these sources run Vivado batch scripts bd.tcl, impl.tcl and close.tcl in sequence. The packaged bitstream is the tested one.
