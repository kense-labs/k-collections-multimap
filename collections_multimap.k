namespace collections_multimap;
import std;
struct Entry<K, V> { key: K, value: V, tag: u64 }
struct Map<K, V> { entries: Entry<K, V>[>..] = [] }
inline fn multimap_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "not found"; } return "negative occurrence"; }
inline fn bound<K, V>(m: Map<K, V>&, tag: u64, upper: bool) -> i64 {
    var lo = 0; var hi = m.entries.len;
    while lo < hi {
        let mid = lo + ((hi - lo) >> 1);
        if mid >= 0 && mid < m.entries.len {
            let h = m.entries[mid].tag;
            if h < tag || (upper && h == tag) { lo = mid + 1; } else { hi = mid; }
        }
    }
    return lo;
}
inline fn add<K, V>(m: Map<K, V>&, key: K, value: V) {
    let h = key.hash(); let pos = bound(m, h, true); let item = Entry<K, V> { key: key, value: value, tag: h };
    var j = m.entries.len; m.entries.push(item);
    while j > pos && j > 0 && j < m.entries.len { m.entries[j] = m.entries[j - 1]; j -= 1; }
    if pos >= 0 && pos < m.entries.len { m.entries[pos] = item; }
}
inline fn values_for<K, V>(m: Map<K, V>&, key: K, out: V[>..]&) -> i64 {
    let h = key.hash(); let prior = out.len;
    let a = bound(m, h, false); let b = bound(m, h, true);
    let lo = if a < 0 { 0 } else { a }; let hi = if b > m.entries.len { m.entries.len } else { b };
    for i in lo..hi { if m.entries[i].key == key { out.push(m.entries[i].value); } }
    return if prior == out.len { 1 } else { 0 };
}
inline fn count_for<K, V>(m: Map<K, V>&, key: K) -> i64 {
    let h = key.hash(); var n = 0;
    let a = bound(m, h, false); let b = bound(m, h, true);
    let lo = if a < 0 { 0 } else { a }; let hi = if b > m.entries.len { m.entries.len } else { b };
    for i in lo..hi { if m.entries[i].key == key { n += 1; } }
    return n;
}
inline fn contains<K, V>(m: Map<K, V>&, key: K) -> bool {
    let h = key.hash();
    let a = bound(m, h, false); let b = bound(m, h, true);
    let lo = if a < 0 { 0 } else { a }; let hi = if b > m.entries.len { m.entries.len } else { b };
    for i in lo..hi { if m.entries[i].key == key { return true; } }
    return false;
}
inline fn erase<K, V>(m: Map<K, V>&, key: K, occurrence: i64) -> i64 {
    if occurrence < 0 { return 2; }
    let h = key.hash(); var n = 0;
    let a = bound(m, h, false); let b = bound(m, h, true);
    let lo = if a < 0 { 0 } else { a }; let hi = if b > m.entries.len { m.entries.len } else { b };
    for i in lo..hi {
        if i >= 0 && i < m.entries.len && m.entries[i].key == key {
            if n == occurrence {
                for j in i + 1..m.entries.len { if j > 0 && j < m.entries.len { m.entries[j - 1] = m.entries[j]; } } m.entries.pop(); return 0;
            }
            n += 1;
        }
    }
    return 1;
}
inline fn erase_all<K, V>(m: Map<K, V>&, key: K) -> i64 {
    let h = key.hash();
    let a = bound(m, h, false); let b = bound(m, h, true);
    let lo = if a < 0 { 0 } else { a }; let hi = if b > m.entries.len { m.entries.len } else { b };
    var w = lo;
    for i in lo..hi {
        if m.entries[i].key != key {
            if w != i { m.entries[w] = m.entries[i]; }
            w += 1;
        }
    }
    let removed = hi - w;
    if removed > 0 {
        for i in hi..m.entries.len { m.entries[w] = m.entries[i]; w += 1; }
        for _ in removed { m.entries.pop(); }
    }
    return removed;
}
inline fn len<K, V>(m: Map<K, V>&) -> i64 { return m.entries.len; }
inline fn is_empty<K, V>(m: Map<K, V>&) -> bool { return m.entries.len == 0; }
inline fn clear<K, V>(m: Map<K, V>&) { m.entries = []; }
inline fn each_pair<K, V, F>(m: Map<K, V>&) { for item in m.entries { F(item.key, item.value); } }
