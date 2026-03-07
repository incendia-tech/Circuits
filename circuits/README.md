# Vote circuit (Noir + UltraHonk)

This directory contains the **Noir** vote circuit and **UltraHonk** verification, refactored from the previous Circom/Groth16 setup.

## Structure

- `src/main.nr` – Main vote circuit (nullifier, merkle inclusion, burn address).
- `src/hash.nr`, `src/nullifier.nr`, `src/merkle_tree.nr`, `src/burn_address.nr` – Circuit modules.
- `vote/` – Verifier contract and build artifacts.
- `Nargo.toml` – Noir package config.

## Public inputs (same as before)

Order of public inputs: `ceremony_id`, `nullifier`, `vote`, `revote`, `mt_root`.

## Build and prove

1. **Compile**
   ```bash
   nargo compile
   ```
   Produces `target/vote_circuit.json`.

2. **Prove (UltraHonk)**  
   Use [NoirJS](https://github.com/noir-lang/noir/tree/master/tooling/noir_js) with `UltraHonkBackend`:
   ```bash
   npm install @noir-lang/noir_js @noir-lang/bb.js
   ```
   Then in JS/TS use `UltraHonkBackend` for `proof()` and `verify()`.

3. **Generate Solidity verifier (UltraHonk)**  
   Using Barretenberg’s `bb`:
   ```bash
   bb write_vk -b ./target/vote_circuit.json -o ./target --oracle_hash keccak
   bb write_solidity_verifier -k ./target/vk -o ./vote/UltraHonkVerifier.sol
   ```
   Deploy `vote/UltraHonkVerifier.sol` and use it instead of the old Groth16 verifier.

## Differences from Circom version

- **Hash**: This circuit uses **Pedersen** (Noir stdlib). The original Circom circuit used **Poseidon** (circomlib). Nullifier and burn-address values will not match the old circuit; for compatibility you’d need a Noir Poseidon library with the same parameters as circomlib.
- **MPT**: In-circuit **MPT/account proof** (Keccak, RLP, state root verification) is **not** implemented. This circuit only proves: burn address derivation, nullifier, and 2-level merkle inclusion. To prove account inclusion in a state root you would need to add Keccak256 + RLP + MPT (or verify MPT off-chain and pass a digest).

## Prover input (Prover.toml)

Use field elements (decimal or hex). Example shape:

- Private: `secret`, `random_secret`, `blinding_factor`, `vote_val`, `revote_val`, `mt_leaf`, `mt_path_elements`, `mt_path_indices`, `voting_block_hash`, `address`
- Public: `ceremony_id`, `nullifier`, `vote`, `revote`, `mt_root`

Convert from the old `vote.json` (hex strings) to field values as needed.
