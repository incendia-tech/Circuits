// Burn address and secret commitment.
// address = H(secret, ceremonyID, blinding_factor, random_secret, voting_block_hash, action_value)
// secret_commitment = H(secret, random_secret)
// Original vote.circom does not wire voting_block_hash; we use 0 for compatibility.

use crate::hash::{hash_2, hash_6};

pub fn burn_address(
    secret: Field,
    blinding_factor: Field,
    ceremony_id: Field,
    random_secret: Field,
    voting_block_hash: Field,
    action_value: Field,
) -> (Field, Field) {
    let address = hash_6(secret, ceremony_id, blinding_factor, random_secret, voting_block_hash, action_value);
    let secret_commitment = hash_2(secret, random_secret);
    (address, secret_commitment)
}
