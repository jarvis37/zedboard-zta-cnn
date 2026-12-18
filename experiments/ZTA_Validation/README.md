# ZTA-CNN on ZedBoard | CIFAR-10 validation
This folder contains the tested FPGA bitstream, RV32 firmware and kernel sources, a desktop demo, board outputs and independent NumPy reference scores. The matching Vivado project sources are in the ZTA_Speed package. Tested with Vivado and Vitis 2025.2 on Windows and ZedBoard Rev F.

## Browse or demonstrate
Extract the entire ZIP before launching. Run demo.cmd on Windows, or run python demo.py here. Requires Python with Tk, NumPy and Pillow. The default view uses previously measured board scores and needs no board. Enter an index from 0 to 9999 and select Show saved, or choose Random. The bars are raw scores rather than probabilities.

Live JTAG resets the connected board, programs volatile FPGA memory and writes DDR. Use only on the idle matching board with JTAG boot and J17 connected. Set XSDB to the absolute path of xsdb.bat if it differs from the default S drive location. Live transfers one image, verifies the board response against the saved run, and displays its top five scores. The interface specifies whether results came from saved scores or a new run. No flash or SD writes are used.

## Reproduce the evaluation
The official CIFAR-10 binary test batch is available from https://www.cs.toronto.edu/~kriz/cifar.html (Alex Krizhevsky, Vinod Nair and Geoffrey Hinton). Images and labels are included for the local demo. For a fresh extract, save the official binary archive as cifar.tar.gz and run python prepare.py. The script checks the published MD5, confirms class counts and separates labels from planar RGB pixels. The model comes from the team's cifar10_zta.tflite. This implementation is fixed to that model.

1. From firmware, run validate.ps1 to rebuild on the original toolchain if needed. A prebuilt validate.bin is included.
2. Run xsdb.bat validate.tcl from this directory in a Vitis environment. Capture the output in validate.log. This resets the board and replaces scores.bin. The log includes timing and checksums. Leave the USB cable and power connected through completion.
3. Run python hostcheck.py to regenerate reference.bin. This NumPy implementation reads weights, biases and quantization parameters from the model. It uses the project's integer rounding rule. This is a software comparison and does not establish equivalence to every TensorFlow Lite runtime.
4. Run python report.py with NumPy and Matplotlib. It checks the logged pixel and score FNV-1a checksums, then creates results.json, predictions.csv, two charts and validation.pdf. The saved validation.log and raw results document the measured run.

## Measurement
The seven convolution layers, bias, fixed-point requantization and saturation run on four ZTA cores. RV32 coordinates memory transfers, packs weights and RGB data, and computes average pooling. The board receives the model and test pixels. Ground-truth labels stay on the host. The host measures elapsed time from processor release to completion using JTAG polling every 50 ms. Initialization is included. File loading, board programming, final checksums and score readback are excluded. The reported throughput is for inputs resident in DDR. It does not include a camera, display or USB streaming. Accuracy uses the highest unsigned byte score with the lowest class index breaking ties.

The earlier ZTA_Speed firmware combined both clipping operations in one kernel. Full validation exposed overflow above 255. This package separates upper and lower clipping in tile.p and tile.m. Use the included validate.bin for the corrected results.
