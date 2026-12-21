import std;
import collections_multimap from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for mask in 32 { for key in 2 { for pos in 7 {
        var m = collections_multimap::Map<i64, i64> { .. }; var count = 0; var ok = true; var drop = -1;
        for j in 5 {
            let x = (mask >> j) & 1; collections_multimap::add(m, x, j);
            if x == key { if count == pos - 1 { drop = j; } count += 1; }
            var v: i64[>..] = []; let rc = collections_multimap::values_for(m, key, v);
            if v.len != count || (rc == 0) != (count > 0) || collections_multimap::count_for(m, key) != count || collections_multimap::contains(m, key) != (count > 0) { ok = false; }
        }
        let rc = collections_multimap::erase(m, key, pos - 1); let want = drop >= 0;
        for q in 2 {
            var out: i64[>..] = []; let found = collections_multimap::values_for(m, q, out); var n = 0;
            for j in 5 { if ((mask >> j) & 1) == q && j != drop { if n >= out.len || out[n] != j { ok = false; } n += 1; } }
            if n != out.len || (found == 0) != (n > 0) { ok = false; }
        }
        var bits = 0; collections_multimap::each_pair(m) { x, y => bits += 1 << y; };
        let rem_cnt = collections_multimap::count_for(m, key);
        let erased_all = collections_multimap::erase_all(m, key);
        if erased_all != rem_cnt || collections_multimap::contains(m, key) { ok = false; }
        collections_multimap::clear(m);
        if !collections_multimap::is_empty(m) || collections_multimap::len(m) != 0 { ok = false; }
        law(k, want, rc == 0, ok && bits == (if want { 31 - (1 << drop) } else { 31 })); k += 1;
    } } }
}
