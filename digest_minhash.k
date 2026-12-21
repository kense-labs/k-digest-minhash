namespace digest_minhash;

import std;
import .internal.digest_minhash_core;

struct MinHashSig {
    mins:       u64[16] = [0xffffffffffffffff; 16],
    elem_count: i64     = 0,
}

inline fn minhash_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty_signature";
}

inline fn add_element(sig: MinHashSig&, elem: const u8[:]) {
    if elem.len == 0 {
        return;
    }
    for i in 16 {
        let h = digest_minhash_core::perm_hash(elem, i);
        if h < sig.mins[i] {
            sig.mins[i] = h;
        }
    }
    sig.elem_count += 1;
}

inline fn estimate_similarity(a: MinHashSig&, b: MinHashSig&, permille: i64&) -> i64 {
    permille = 0;
    if a.elem_count == 0 || b.elem_count == 0 {
        return 1;
    }
    var matches: i64 = 0;
    for i in 16 {
        if a.mins[i] == b.mins[i] {
            matches += 1;
        }
    }
    permille = (matches * 1000) >> 4;
    return 0;
}
