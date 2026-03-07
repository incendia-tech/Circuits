// Vote circuit (Noir + UltraHonk).
// Refactored from Circom/Groth16. Proves: burn address, nullifier, merkle inclusion.
// MPT (account proof with Keccak/RLP) is not included; see README.

mod hash;
mod nullifier;
mod merkle_tree;
mod burn_address;

use crate::burn_address::burn_address;
use crate::merkle_tree::compute_root;
use crate::nullifier::compute_nullifier;

fn main(
    // === Private inputs ===
    secret: Field,
    random_secret: Field,
    blinding_factor: Field,
    vote_val: Field,
    revote_val: Field,
    mt_leaf: Field,
    mt_path_elements: [Field; 2],
    mt_path_indices: [Field; 2],
    voting_block_hash: Field, // 0 in original vote.circom (not wired)
    // === Public inputs (revealed to verifier) ===
    ceremony_id: pub Field,
    nullifier: pub Field,
    vote: pub Field,
    revote: pub Field,
    mt_root: pub Field,
    // === Account address (must equal burn address output) ===
    address: Field,
) {
    // Binary checks
    assert(vote_val * (1 - vote_val) == 0);
    assert(revote_val * (1 - revote_val) == 0);

    // Burn address: (address_out, secret_commitment) = f(secret, bf, ceremony_id, random_secret, voting_block_hash, vote)
    let (address_out, secret_commitment) = burn_address(
        secret,
        blinding_factor,
        ceremony_id,
        random_secret,
        voting_block_hash,
        vote_val,
    );
    assert(address == address_out);

    // Merkle inclusion: leaf = secret_commitment, recompute root
    assert(mt_leaf == secret_commitment);
    let computed_root = compute_root(mt_leaf, mt_path_elements, mt_path_indices);
    assert(computed_root == mt_root);

    // Nullifier
    let computed_nullifier = compute_nullifier(secret, ceremony_id, blinding_factor);
    assert(computed_nullifier == nullifier);

    // Public inputs (ceremony_id, nullifier, vote, revote, mt_root) are already pub parameters
    assert(vote == vote_val);
    assert(revote == revote_val);
}
