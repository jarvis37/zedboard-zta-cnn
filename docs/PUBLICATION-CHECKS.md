# Publication checks

Checked while preparing this consolidated repository:

- Installed the frontend dependencies using `pnpm install --frozen-lockfile`.
- Built the frontend successfully using `pnpm build` (TypeScript and Vite).
- Compiled the primary `demo/board.py` and `demo/bridge.py` Python files for syntax verification.
- Checked relative file links in the root README.
- Scanned the packaged source for common access-token and private-key patterns; none were found.
- Recorded SHA-256 hashes for the deployed bitstream, model, firmware and known-image input in `SHA256SUMS.txt`.

These checks do not constitute a new physical-board test, full Vivado rebuild, or model retraining. Hardware performance figures come from the included recorded experiments. The publication changes to the live runner only add configurable paths and board serial selection.
