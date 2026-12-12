import std;
import cli_help from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 64 { var out: u8[>..] = []; let ok = cli_help::render_help(if i < 32 { "k" } else { "" }, ["-v"], ["on"], i % 32, out);
        let expected = "Usage: k\n  -v  on\n";
        law(i, i < 32 && i >= expected.len, ok, if ok { out[..] == expected } else { out.len == 0 }); }
}
