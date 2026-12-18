# Source provenance and reproduction notes

This is a consolidated project snapshot, not a claim that all code was written from scratch.

- Software models, training tools, checker, website and reports derive from https://github.com/ayushjo/zta-cnn and the project team's later ZedBoard work.
- ztachip hardware/software derives from https://github.com/ztachip/ztachip at revision `9105199fe7eb87e0a306cd71fb2f3adaab7ce0a8`. Apache 2.0 notices are retained. Project-specific changes include the Zynq integration, bus adaptation, integer kernels and streaming/benchmark firmware.
- Vivado-generated initialization and platform artifacts belong to the associated tool flow. AMD/Xilinx tools, installers and third-party Python/Node packages are not bundled.
- CIFAR-10 is credited to its original creators. Binary test-image inputs are retained with the experiment evidence; use the official dataset page for its provenance and terms.
- Hardware sources and original reports are preserved. Large generated checkpoints, caches, virtual environments and node_modules are excluded. Rebuild the Vivado project with the Tcl scripts.
- The original software-only README is retained in `software-phase-original.md` for historical context. Statements there about future FPGA work are superseded by the root README and measured experiment folders.
- Archived guides/reports describe the project at their creation time. Some include local development paths. Use the repository's relative paths and current root instructions when reproducing it.
- Publication adds environment-variable overrides for XSDB and board serial in the live runner. The defaults remain those used by the project board. It does not alter CNN arithmetic or the supplied bitstream.

No new hardware benchmark is implied by packaging these files. Previously recorded data, estimated power, and setup instructions are distinguished in the root README.
