// Merkle tree inclusion for 2 levels.
// path_indices: 0 = path_element on right, 1 = path_element on left

use crate::hash::hash_left_right;

pub fn compute_root(leaf: Field, path_elements: [Field; 2], path_indices: [Field; 2]) -> Field {
    assert(path_indices[0] * (1 - path_indices[0]) == 0);
    assert(path_indices[1] * (1 - path_indices[1]) == 0);

    let left0 = (path_elements[0] - leaf) * path_indices[0] + leaf;
    let right0 = (leaf - path_elements[0]) * path_indices[0] + path_elements[0];
    let h0 = hash_left_right(left0, right0);

    let left1 = (path_elements[1] - h0) * path_indices[1] + h0;
    let right1 = (h0 - path_elements[1]) * path_indices[1] + path_elements[1];
    hash_left_right(left1, right1)
}
