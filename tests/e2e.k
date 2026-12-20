import std;
import digest_minhash from "..";

fn main() {
    var a = digest_minhash::MinHashSig { .. };
    var b = digest_minhash::MinHashSig { .. };
    digest_minhash::add_element(a, "apple");
    digest_minhash::add_element(a, "banana");
    digest_minhash::add_element(b, "banana");
    digest_minhash::add_element(b, "apple");

    var sim: i64 = 0;
    assert(digest_minhash::estimate_similarity(a, b, sim) == 0 && sim == 1000);

    var empty = digest_minhash::MinHashSig { .. };
    let rc_e = digest_minhash::estimate_similarity(a, empty, sim);
    assert(rc_e == 1 && sim == 0 && digest_minhash::minhash_diagnostic(rc_e) == "empty_signature");

    // Empty element ignored without changing count
    digest_minhash::add_element(a, "");
    assert(a.elem_count == 2);
    print("E2E OK");
}
