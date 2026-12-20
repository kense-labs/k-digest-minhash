import std;
import digest_minhash from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for a_cnt in 0..4 {
        for b_cnt in 0..4 {
            for same_set in 2 {
                var a = digest_minhash::MinHashSig { .. };
                var b = digest_minhash::MinHashSig { .. };
                for j in a_cnt {
                    var tok = str("x");
                    tok.push((48 + j) as! u8);
                    digest_minhash::add_element(a, tok[..]);
                }
                for j in b_cnt {
                    var tok = str(if same_set == 1 { "x" } else { "y" });
                    tok.push((48 + j) as! u8);
                    digest_minhash::add_element(b, tok[..]);
                }
                var sim: i64 = 0;
                let rc = digest_minhash::estimate_similarity(a, b, sim);
                let expected = a_cnt > 0 && b_cnt > 0;
                let actual = rc == 0;
                let exact_same = same_set == 1 && a_cnt == b_cnt;
                let post = if expected {
                    sim >= 0 && sim <= 1000 && (!exact_same || sim == 1000)
                } else {
                    sim == 0 && rc != 0
                };
                law(idx, expected, actual, post);
                idx += 1;
            }
        }
    }
}
