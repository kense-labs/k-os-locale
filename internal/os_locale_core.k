namespace os_locale_core;

import std;

inline fn is_lower(b: u8) -> bool {
    return b >= 97 && b <= 122;
}

inline fn is_upper(b: u8) -> bool {
    return b >= 65 && b <= 90;
}
