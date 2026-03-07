// Hash helpers for vote circuit.
// Uses Pedersen; for compatibility with original Circom (circomlib Poseidon)
// use a Poseidon library with matching parameters.

use std::hash::pedersen_hash;

/// Hash two field elements (for Merkle tree and secret commitment).
pub fn hash_2(a: Field, b: Field) -> Field {
    pedersen_hash([a, b])
}

/// Hash two field elements (for Merkle tree nodes).
pub fn hash_left_right(left: Field, right: Field) -> Field {
    pedersen_hash([left, right])
}

/// Hash three field elements (for nullifier).
pub fn hash_3(a: Field, b: Field, c: Field) -> Field {
    pedersen_hash([a, b, c])
}

/// Hash six field elements (for burn address).
pub fn hash_6(a: Field, b: Field, c: Field, d: Field, e: Field, f: Field) -> Field {
    pedersen_hash([a, b, c, d, e, f])
}
