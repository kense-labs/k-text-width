import std;
import text_width from "..";

fn main() {
    assert(text_width::columns("a界é") == 4 && text_width::columns("") == 0 && text_width::columns("\n") == -1);
    assert(text_width::columns("😀") == 2);
    print("E2E OK");
}
