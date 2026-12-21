namespace digest_minhash_core;

import std;

let SEEDS: u64[16] = [
    0x9e3779b97f4a7c15, 0xbf58476d1ce4e5b9, 0x94d049bb133111eb, 0x517cc1b727220a95,
    0x2545f4914f6cdd1d, 0x6c62272e07bb0142, 0x9e3779b185ebca87, 0xc2b2ae3d27d4eb4f,
    0x165667b19e3779f9, 0x85ebca77c2b2ae63, 0x27d4eb2f165667c5, 0xa24baed4963ee407,
    0x9fb21c651e98df25, 0xd1b54a32d192ed03, 0x94d049bb133111f3, 0x369dea0f31a53f85,
];

inline fn perm_hash(elem: const u8[:], k: i64) -> u64 {
    var h = SEEDS[k];
    for i in elem.len {
        h ^= elem[i];
        h *= 1099511628211;
    }
    h ^= h >> 30;
    h *= 0xbf58476d1ce4e5b9;
    h ^= h >> 27;
    return h;
}
