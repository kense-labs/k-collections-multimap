import std;
import collections_multimap from "..";
struct Key { n: i64 }
fn hash(k: Key) -> u64 { return 1; }
fn main() {
    var m = collections_multimap::Map<Key, i64> { .. }; var v: i64[>..] = [];
    let a = Key { n: 1 }; let b = Key { n: 2 };
    assert(collections_multimap::is_empty(m) && collections_multimap::len(m) == 0 && !collections_multimap::contains(m, a));
    assert(collections_multimap::values_for(m, a, v) == 1 && v.len == 0);
    collections_multimap::add(m, a, 7); collections_multimap::add(m, b, 9); collections_multimap::add(m, a, 7);
    assert(!collections_multimap::is_empty(m) && collections_multimap::len(m) == 3);
    assert(collections_multimap::contains(m, a) && collections_multimap::count_for(m, a) == 2 && collections_multimap::count_for(m, b) == 1);
    assert(collections_multimap::values_for(m, a, v) == 0 && v.len == 2 && v[0] == 7 && v[1] == 7);
    assert(collections_multimap::multimap_diagnostic(collections_multimap::erase(m, a, -1)) == "negative occurrence");
    assert(collections_multimap::erase(m, a, 0) == 0 && collections_multimap::erase(m, a, 1) == 1);
    var total = 0; collections_multimap::each_pair(m) { key, value => total += key.n * value; }; assert(total == 25);
    assert(collections_multimap::erase_all(m, a) == 1 && !collections_multimap::contains(m, a) && collections_multimap::len(m) == 1);
    var other = collections_multimap::Map<Key, i64> { .. }; collections_multimap::add(other, b, 9);
    assert(collections_multimap::values_for(other, b, v) == 0 && v[2] == 9);
    collections_multimap::clear(other);
    assert(collections_multimap::is_empty(other));
    print("E2E OK");
}
