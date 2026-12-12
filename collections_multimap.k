namespace collections_multimap;
import std;
struct Entry<K, V> { key: K, value: V, tag: u64 }
struct Map<K, V> { entries: Entry<K, V>[>..] = [] }
fn multimap_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "not found"; } return "negative occurrence"; }
fn bound<K, V>(m: Map<K, V>&, tag: u64, upper: bool) -> i64 {
    var lo = 0; var hi = m.entries.len;
    while lo < hi { let mid = lo + (hi - lo) / 2; let h = m.entries[mid].tag; if h < tag || (upper && h == tag) { lo = mid + 1; } else { hi = mid; } }
    return lo;
}
fn add<K, V>(m: Map<K, V>&, key: K, value: V) {
    let h = key.hash(); let pos = bound(m, h, true); let item = Entry<K, V> { key: key, value: value, tag: h };
    var j = m.entries.len; m.entries.push(item); while j > pos { m.entries[j] = m.entries[j - 1]; j -= 1; } m.entries[pos] = item;
}
fn values_for<K, V>(m: Map<K, V>&, key: K, out: V[>..]&) -> i64 {
    let h = key.hash(); let prior = out.len;
    for i in bound(m, h, false)..bound(m, h, true) { if m.entries[i].key == key { out.push(m.entries[i].value); } }
    return if prior == out.len { 1 } else { 0 };
}
fn erase<K, V>(m: Map<K, V>&, key: K, occurrence: i64) -> i64 {
    if occurrence < 0 { return 2; }
    let h = key.hash(); var n = 0;
    for i in bound(m, h, false)..bound(m, h, true) {
        if m.entries[i].key == key {
            if n == occurrence {
                for j in i + 1..m.entries.len { m.entries[j - 1] = m.entries[j]; } m.entries.pop(); return 0;
            }
            n += 1;
        }
    }
    return 1;
}
fn each_pair<K, V, F>(m: Map<K, V>&) { for item in m.entries { F(item.key, item.value); } }
