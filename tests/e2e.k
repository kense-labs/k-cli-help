import std;
import cli_help from "..";

fn main() {
    var out: u8[>..] = []; assert(cli_help::render_help("tool", ["-v", "--help"], ["version", "帮助"], 128, out));
    assert(out[..] == "Usage: tool\n  -v      version\n  --help  帮助\n");
    assert(!cli_help::render_help("t", ["-v", "-v"], ["a", "b"], 100, out));
    print("E2E OK");
}
