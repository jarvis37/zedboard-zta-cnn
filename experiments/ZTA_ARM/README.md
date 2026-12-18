# ZedBoard ARM Cortex-A9 and ZTA comparison
This archive includes the bare-metal CPU baseline, both board score files, the complete input data, per-image cycle measurements, comparison code and charts. The paired ZTA_Validation archive contains the accelerator implementation and its original execution log.

## Configuration
- XC7Z020 ZedBoard Rev F with the ZedBoard PS preset. Vivado reports a nominal Cortex-A9 clock of 666.67 MHz. The ARM program runs on core 0. Core 1 performs no inference.
- Vitis 2025.2 ARM GNU compiler 13.3.0, -O3, ARM mode, NEON, hard float ABI. The convolution is integer only. The startup code initializes identity-mapped memory, L1 caches and the shared L2 cache. The mailbox is noncacheable. The binary uses 4-pixel by 8-channel NEON multiply-accumulate blocks, with 32-pixel input tiles. Products accumulate into signed 32-bit values. The output multiplier uses signed 64-bit arithmetic. This is a custom implementation, not a claim about the fastest possible ARM library.
- The ZTA execution used the earlier corrected validation firmware on the same board. Four accelerator cores handle the convolutions, scaling and saturation. RV32 controls the job, prepares data and pools. Fabric clocks are 80 and 160 MHz. No inference runs on ARM during the ZTA benchmark.
- Both use the same fixed uint8 TFLite weights, layer constants, rounding rule and CIFAR-10 test batch. The model is read from known offsets in model.bin. Changing the architecture or model requires regenerating the constants. Labels stay on the laptop. CIFAR-10 binary dataset source https://www.cs.toronto.edu/~kriz/cifar.html
- Class IDs 0 through 9 are airplane, automobile, bird, cat, deer, dog, frog, horse, ship and truck. Ties favor the lower ID.

## Timing and checks
One complete run per implementation on separate occasions. XSDB host elapsed time starts at execution release after the model and images are in DDR. It includes startup, weight preparation, computation and output storage. Completion is polled at approximately 50 ms intervals. Input transfer, score readback, checksum calculation and camera I/O are excluded. Mean time per image is elapsed time divided by 10,000. It is a batch metric, not cold-start or interactive latency. The two implementations have different control overheads, including per-layer profiling on ARM. ARM cycle counts are read from PMCCNTR around each convolution, excluding average pooling. They are not used for the end-to-end comparison. No energy or power figures are inferred.
 
The host checks model and pixel SHA-256, compares the board-reported FNV-1a checksums of pixels and scores with the saved files and compares all 100,000 score bytes. The ZTA log is copied from ZTA_Validation/validate.log. ARM results are from the new run. No expected scores are embedded in ARM inference.

## Reproduction
1. Extract the archive into a short Windows path. Run build.ps1 from PowerShell in the extracted directory. Adjust the compiler path for other installations. The ELF is included.
2. Use only the idle matching board in JTAG boot mode via J17. arm.tcl resets the board and writes volatile DDR, leaving ARM core 0 halted after readback. It does not program flash or SD. Save earlier results separately before rerunning. From PowerShell with Vitis XSDB on PATH run xsdb.bat arm.tcl *> arm.log. Add demo after arm.tcl for one test image and redirect to demo.log instead.
3. Run python compare.py with NumPy and Matplotlib to regenerate the comparison and check the data. The timing values are specific to this setup. See comparison.json, predictions.csv and layer_cycles.csv for machine-readable results.

