namespace cli_help;

import std;

inline fn printable(s: const u8[:]) -> bool { for c in s { if c < 32 || c == 127 { return false; } } return true; }
inline fn render_help(name: const u8[:], flags: const u8[:][:], docs: const u8[:][:], limit: i64, out: u8[>..]&) -> bool {
    if name.len == 0 || !printable(name) || flags.len != docs.len { return false; }
    var width = 0; for i in flags.len { let f = flags[i];
        if f.len < 2 || f[0] != '-' || contains(f, 32) || !printable(f) || !printable(docs[i]) { return false; }
        for j in i { if flags[j] == f { return false; } } width = max(width, f.len); }
    var b = str("Usage: ", name, "\n");
    for i in flags.len { format(b, "  ", flags[i]); for j in width - flags[i].len + 2 { b.push(32); } format(b, docs[i], "\n"); }
    if b.len > limit { return false; } out.append(b); return true;
}
