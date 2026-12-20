namespace os_locale_core;

import std;

fn is_lower(b: u8) -> bool {
    return b >= 97 && b <= 122;
}

fn is_upper(b: u8) -> bool {
    return b >= 65 && b <= 90;
}
