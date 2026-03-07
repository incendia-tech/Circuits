// Nullifier: nullifier = H(secret, ceremonyID, blindingFactor)
// Matches Circom nullifier.circom logic (with Pedersen instead of Poseidon here).

use crate::hash::hash_3;

pub fn compute_nullifier(secret: Field, ceremony_id: Field, blinding_factor: Field) -> Field {
    hash_3(secret, ceremony_id, blinding_factor)
}
