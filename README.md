# FPGA-Based AI Accelerator for Real-Time Image Classification

**Hardware-aware CIFAR-10 CNN training, quantization and deployment on a ZedBoard using the open-source ztachip accelerator.**

This repository brings together the software model, modified FPGA design, RISC-V firmware, board communication, website demo and experimental evidence. The goal is to build a CNN that fits the accelerator's supported operations and executes its convolution MAC work in FPGA programmable logic.

**Project website:** [jarvis37.github.io/zta-cnn](https://jarvis37.github.io/zta-cnn/) · **Live board interface:** [Demo](https://jarvis37.github.io/zta-cnn/demo)

> The website needs a locally connected, powered ZedBoard and the Python bridge for live FPGA inference. Opening the site alone does not run a remote FPGA. The trained models and recorded reports can be inspected without a board.

## Results at a glance

| Measurement | Result | Scope |
|---|---:|---|
| Board accuracy | **88.31%** | 8,831 correct out of 10,000 CIFAR-10 test images |
| Integer-reference agreement | **100,000 / 100,000 scores** | Ten output scores per test image |
| ARM Cortex-A9 latency | **39.426 ms/image** | On-board optimized CPU baseline, same model |
| Four-core FPGA latency | **27.964 ms/image** | Full 10,000-image baseline benchmark |
| Optimized pooling run | **27.850 ms/image** | 10,000-image tuned run; about 1.42× faster than ARM |
| FPGA vs ARM speedup | **about 1.41×** | 39.426 / 27.964; excludes loading and UI |
| Routed FPGA resources | **39,386 LUTs; 50,147 FFs; 115 BRAMs; 56 DSPs** | See original Vivado utilization report |
| Website webcam throughput | **26.28 FPS in a recorded run** | Browser + transport + board; another rehearsal recorded 22.53 FPS |

Sources: [benchmark table](experiments/ZTA_Benchmarks/summary.csv), [validation](experiments/ZTA_Validation/results.json), [utilization](hardware/final_util.rpt), [browser run](docs/website-published-fps.json), [rehearsal](docs/copy-rehearsal-fps.json).

![CIFAR-10 validation confusion matrix](experiments/ZTA_Validation/confusion.png)

These measurements do **not** establish that the FPGA is faster than every CPU. A modern laptop CPU and an embedded Cortex-A9 are different baselines. Likewise, compute latency is not the same as upload-to-answer latency: a new website session programs and initializes the board and runs a self-test before inference.

## What the project contributes

- A CNN designed around accelerator operator and numeric-format constraints, rather than an arbitrary model exported after training.
- A per-tensor INT8-to-UINT8 conversion workflow and a compatibility checker for the ztachip importer.
- Zynq PS/DDR integration for a four-core ztachip design, including adaptation to a 64-bit external memory path.
- Model-specific integer convolution kernels and RISC-V orchestration, with score-level reference validation.
- An on-board ARM comparison, layer-wise timings, core-scaling experiments, utilization reports and explicitly labelled energy estimates.
- A local website-to-board interface for individual images and webcam frames.

The project builds on existing open-source work. It does not claim to invent CNNs, RISC-V, ztachip or FPGA acceleration.

## Architecture and data flow

```mermaid
flowchart LR
    A[Image upload / webcam] --> B[Browser: resize to 32 × 32, planar RGB]
    B --> C[Local Python bridge: pairing + WebSocket]
    C --> D[Vitis XSDB / USB JTAG]
    D --> E[Zynq PS DDR controller and external DDR]
    E <-->|AXI HP0, 64-bit| F[Programmable logic: ztachip]
    F --> G[RISC-V controller: scheduling and integer processing]
    G --> H[Four parallel PCOREs: convolution kernels]
    H --> E
    E --> I[Ten class scores]
    I --> C
    C --> J[Browser: class and score display]
```

The PS supplies the DDR subsystem. In the FPGA demo the Cortex-A9 is halted while the programmable-logic accelerator runs; the separate ARM benchmark intentionally runs CNN software on the A9. The RISC-V controller and ZTA compute cores are different components. Four ZTA cores does not mean four ARM processors.

The deployed model is a compact convolutional network for the ten CIFAR-10 classes: airplane, automobile, bird, cat, deer, dog, frog, horse, ship and truck. Strided convolutions replace unsupported pooling operations where appropriate; convolution and global pooling replace a conventional dense classifier. See [model definitions](src/zcnn/models.py) and [deployed firmware](demo/firmware/stream.c) for the exact implementation. The ten integer outputs should not automatically be interpreted as calibrated probabilities.

## Repository map

| Path | Contents |
|---|---|
| [`src/zcnn/`](src/zcnn/) | Models, training, quantization, compatibility checks, evaluation |
| [`artifacts/`](artifacts/) | Trained Keras/TFLite models and software export assets |
| [`hardware/`](hardware/) | Modified HDL, Vivado Tcl, bitstream, XSA and timing/utilization reports |
| [`demo/`](demo/) | Final live bridge, board protocol, model, bitstream and streaming firmware |
| [`experiments/`](experiments/) | ARM, validation, scaling, latency and estimated-energy experiments |
| [`web/`](web/) | React/Vite website and static data |
| [`server/`](server/) | Software API and static-site export utilities |
| [`reports/`](reports/) | Original model training and software evaluation reports |
| [`docs/`](docs/) | Final report, paper, presentation guides and provenance notes |
| [`tests/`](tests/) | Software toolchain tests |

The **final live runtime is `demo/`**. Some experiment folders contain earlier firmware, models or historical results. Their original READMEs are retained as experiment records; use this root README for the current project overview.

## Run the FPGA website demo

### Requirements

- ZedBoard with XC7Z020, its normal external power supply, and a USB data cable connected to **PROG/J17**.
- JTAG boot configuration, with the board idle and available for programming. Follow the board manual for jumper settings; change jumpers only with power off.
- Windows, Python, AMD Vivado/Vitis **2025.2**, XSDB and working JTAG cable drivers.
- Internet access for the existing hosted website. A webcam is optional.

The following commands are for PowerShell:

```powershell
git clone https://github.com/jarvis37/zedboard-zta-cnn.git
cd zedboard-zta-cnn
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r demo/requirements.txt

# Set this to your installed XSDB executable.
$env:ZTA_XSDB = 'S:\Xilinx\2025.2\Vitis\bin\xsdb.bat'

# Default is the project board. Set your own serial when using another board.
$env:ZTA_BOARD_SERIAL = '210248B77C8C'
python -B demo/bridge.py
```

1. Keep the bridge terminal open. It prints a new pairing code each time it starts.
2. Open the [live demo](https://jarvis37.github.io/zta-cnn/demo) and enter that code.
3. Choose a CIFAR-10 example or upload an image. Wait for board initialization and the known-image self-test.
4. Read the returned class and scores. For webcam use, allow camera access and start the stream.
5. Stop the website stream before exiting the bridge with **Ctrl+C**.

To verify the board without the website, run `python demo/board.py`; a successful known-image check prints `PASS`. This programs the board and changes volatile FPGA/DDR state. It does not write a boot image to flash or SD.

The bridge binds to `127.0.0.1:18737`, validates the website origin, and allows one board session. It is configured for the existing `https://jarvis37.github.io` site. If hosting elsewhere, update the allowed origin and frontend connection settings deliberately. Browser permissions for local-network connections may also apply.

### What is loaded onto the FPGA?

| File | Purpose |
|---|---|
| `demo/zed_zta.bit` | Configures the FPGA circuit |
| `demo/stream.tcl` | Connects through XSDB, initializes PS/DDR, programs and controls the board |
| `demo/ps7_init.tcl` | Generated Zynq processing-system initialization |
| `demo/firmware/stream.bin` | RISC-V streaming firmware |
| `demo/model.bin` | Deployed model payload |
| `demo/demo.bin` | **3,072-byte test image**, not an executable |
| `demo/board.py` | Host board protocol and known-image self-test |
| `demo/bridge.py` | Pairing and website-to-board transport |

A bitstream is built when the hardware design changes. It is reused for normal inference. XSDB can load it without opening the Vivado GUI. Image capture, resizing and display happen on the PC; the deployed CNN arithmetic happens on the board.

## Open and rebuild the hardware in Vivado

The reproducible entry point is the Tcl source, rather than a machine-specific generated `.xpr` directory. In a Vivado-enabled shell, starting from `hardware/`:

```powershell
vivado -mode batch -source bd.tcl
vivado -mode batch -source impl.tcl
vivado -mode batch -source close.tcl
```

`bd.tcl` creates **`hardware/project/zed.xpr`** and the Zynq block design. Open that project in Vivado to inspect the PS, AXI connections and hierarchy. The next scripts synthesize, implement, check timing and export the bitstream. These scripts use Vivado 2025.2 IP versions and project-specific timing checks; review errors rather than bypassing them when changing tools or hardware.

The included bitstream is the previously tested artifact. A fresh full FPGA implementation has not been rerun merely to publish this repository. Firmware build scripts, including `demo/firmware/stream.ps1`, retain original compiler paths: adjust their RISC-V toolchain prefix before rebuilding. Generated kernel sources are included.

## Train, quantize and evaluate the model

The original training environment uses Python 3.12, `uv`, and the dependencies in `pyproject.toml` / `uv.lock`. The Makefile was developed for a Unix-like shell; on Windows use a suitable shell or execute its Python module commands individually.

```bash
uv sync --python 3.12
uv run python -m zcnn.train
uv run python -m zcnn.quantize
uv run python -m zcnn.evaluate
uv run python -m zcnn.ztachip_check artifacts/zta_plain_uint8.tflite
uv run pytest -q
```

Some compatibility tests use upstream ztachip as a reference. Obtain the pinned source when needed:

```bash
git clone https://github.com/ztachip/ztachip.git third_party/ztachip
git -C third_party/ztachip checkout 9105199fe7eb87e0a306cd71fb2f3adaab7ce0a8
```

Retraining does not automatically replace the deployed firmware and its model-specific constants. Regenerate the export and reference data, rebuild the corresponding firmware, and rerun score-level validation before replacing `demo/` artifacts.

## Website development

The frontend source is in `web/`. With Node.js and pnpm installed:

```bash
cd web
pnpm install --frozen-lockfile
pnpm build
```

The site retains the original `/zta-cnn/` deployment configuration and existing GitHub Pages address. Creating this repository does not redeploy or replace that website. The older software backend is distinct from the live FPGA bridge.

## Experimental interpretation and limitations

- **Power is estimated, not physically measured.** `experiments/ZTA_Energy/` contains Vivado vectorless on-chip estimates. The historical summary uses an earlier ARM timing; do not mix it with a later benchmark without recomputing energy. Estimated power is approximately 1.681 W for ARM and 3.245 W for PS+PL. This setup does not demonstrate lower energy per inference.
- **Scaling has two meanings.** Active-core timings compare 1/2/4 enabled cores on a common design; physical synthesis reports compare differently sized designs. They are not interchangeable.
- **Webcam accuracy is not CIFAR-10 test accuracy.** Real camera images differ in framing, lighting and background, and are reduced to 32×32. Objects outside the ten classes are still assigned a class.
- **A first image may take seconds.** Programming, memory initialization and self-test precede the roughly 28 ms computation. Continuous streaming amortizes that setup.
- Tool versions, hardware paths and board serials matter. Historical experiments retain original paths for traceability; the primary live runner supports `ZTA_XSDB` and `ZTA_BOARD_SERIAL` overrides.

## Reports and attribution

- [Final project report](docs/ZTA-CNN-Final-Report.pdf)
- [IEEE-style paper](docs/ZTA-CNN-IEEE-Paper.pdf)
- [LaTeX report sources](docs/report-latex/)
- [Provenance and third-party notices](docs/PROVENANCE.md)

**Team:** Ayush Singh (241010215), Swastik Yadav (241010274), Shivam Tiwari (241010267). **Supervisor:** Dr. Abhishek Sharma. **Institution:** IIIT Naya Raipur, Electronics and Communication Engineering.

Original software project: [ayushjo/zta-cnn](https://github.com/ayushjo/zta-cnn). Accelerator foundation: [ztachip/ztachip](https://github.com/ztachip/ztachip). CIFAR-10: [official dataset](https://www.cs.toronto.edu/~kriz/cifar.html).

Upstream copyright and license notices remain with the relevant source files. The ztachip Apache 2.0 license is included under `licenses/` and the hardware/experiment folders. This repository does not impose a new blanket license on third-party or jointly authored materials.
