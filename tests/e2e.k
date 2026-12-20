import std;
import os_locale from "..";

fn main() {
    let zh = os_locale::current_locale("zh_CN");
    assert(zh.ok && zh.has_region);
    let en = os_locale::current_locale("en-US");
    assert(en.ok && en.has_region);
    let ja = os_locale::current_locale("ja");
    assert(ja.ok && !ja.has_region);

    let bad = os_locale::current_locale("EN_us");
    assert(!bad.ok && bad.rc == 2);
    assert(os_locale::locale_diagnostic(bad.rc) == "malformed locale tag");
    print("E2E OK");
}
