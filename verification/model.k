import std;
import os_locale from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let tags = ["zh_CN", "en-US", "fr", "de_DE", "ja-JP", "", "EN", "zh_cn", "zh/CN", "abc"];
    let exps = [true, true, true, true, true, false, false, false, false, false];
    let regs = [true, true, false, true, true, false, false, false, false, false];
    for rep in 0..2 {
        for i in 0..10 {
            let r = os_locale::current_locale(tags[i]);
            let exp = exps[i];
            let post = if exp { r.rc == 0 && r.has_region == regs[i] && r.lang_code > 0 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
