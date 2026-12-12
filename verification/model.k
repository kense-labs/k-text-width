import std;
import text_width from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 128 { let w = text_width::cell_width(i); law(i, i >= 32 && i <= 126, w >= 0, w == 1 || w == -1); }
}
