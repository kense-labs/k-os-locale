namespace os_locale;

import std;
import .internal.os_locale_core;

struct LocaleInfo {
    ok:          bool = false,
    rc:          i64  = 0,
    has_region:  bool = false,
    lang_code:   i64  = 0,
    region_code: i64  = 0,
}

inline fn locale_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "locale unavailable or empty"; }
    return "malformed locale tag";
}

inline fn current_locale(tag: const u8[:]) -> LocaleInfo {
    if tag.len == 0 {
        return LocaleInfo { ok: false, rc: 1, .. };
    }
    if tag.len == 2 {
        if !os_locale_core::is_lower(tag[0]) || !os_locale_core::is_lower(tag[1]) {
            return LocaleInfo { ok: false, rc: 2, .. };
        }
        let c0: i64 = tag[0];
        let c1: i64 = tag[1];
        let lc = c0 * 256 + c1;
        return LocaleInfo { ok: true, rc: 0, has_region: false, lang_code: lc, region_code: 0 };
    }
    if tag.len == 5 && (tag[2] == 95 || tag[2] == 45) {
        if !os_locale_core::is_lower(tag[0]) || !os_locale_core::is_lower(tag[1]) || !os_locale_core::is_upper(tag[3]) || !os_locale_core::is_upper(tag[4]) {
            return LocaleInfo { ok: false, rc: 2, .. };
        }
        let l0: i64 = tag[0];
        let l1: i64 = tag[1];
        let r0: i64 = tag[3];
        let r1: i64 = tag[4];
        let lc = l0 * 256 + l1;
        let rg = r0 * 256 + r1;
        return LocaleInfo { ok: true, rc: 0, has_region: true, lang_code: lc, region_code: rg };
    }
    return LocaleInfo { ok: false, rc: 2, .. };
}
