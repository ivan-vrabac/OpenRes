//! Company name rules (a port of names.py): no rude names, no impersonation, no characters that could break the game.
use unicode_general_category::{get_general_category as cat, GeneralCategory as G};
use unicode_normalization::UnicodeNormalization;

pub const MIN_LEN: usize = 3;
pub const MAX_LEN: usize = 25;
pub const RULE: &str = "3-25 letters, digits, spaces and . , [ ] ( ) -";
const SYMBOLS: &str = " .,[]()-";
const ALPHABETS: [(u32, u32, &str); 15] = [
    (0x00C0, 0x024F, "latin"), (0x1E00, 0x1EFF, "latin"), (0x0370, 0x03FF, "greek"), (0x0400, 0x04FF, "cyrillic"),
    (0x05D0, 0x05EA, "hebrew"), (0x0620, 0x063F, "arabic"), (0x0641, 0x064A, "arabic"), (0x066E, 0x06D3, "arabic"),
    (0x0900, 0x097F, "devanagari"), (0x0E01, 0x0E3A, "thai"), (0x0E40, 0x0E4E, "thai"), (0x3040, 0x30FF, "kana"),
    (0x3400, 0x4DBF, "han"), (0x4E00, 0x9FFF, "han"), (0xAC00, 0xD7A3, "hangul"),
];
const ANYWHERE: &[&str] = &[
    "nigger", "niger", "nigga", "niga", "faggot", "fagot", "retard", "cunt", "fuck", "fuk", "shit", "bitch",
    "whore", "slut", "rapist", "rape", "nazi", "hitler", "heil", "porn", "penis", "vagina", "pussy",
    "asshole", "bastard", "wank", "jizz", "dildo", "blowjob", "boner", "cock", "dick", "tits", "boob",
    "pedo", "paedo", "molest", "incest", "genocide", "terrorist", "jihad", "hamas", "holocaust",
    "kurac", "kurca", "picka", "pizda", "jebem", "jebi", "jebo", "peder", "kurva", "govno", "sranje",
    "cigan", "debil", "kreten", "idiot", "moron", "suicide", "killyourself", "kys",
    "moderator", "gamemaster", "openresteam",
];
const WHOLE: &[&str] = &["fag", "cum", "sex", "anal", "ass", "hoe", "tit", "nig", "kill", "die", "mod", "gm",
    "system", "server", "null", "undefined", "none", "admin", "official", "support", "staff", "kkk"];

fn script(c: char) -> Option<&'static str> {
    if c.is_ascii() && c.to_ascii_lowercase().is_ascii_lowercase() {
        return Some("latin");
    }
    let n = c as u32;
    ALPHABETS.iter().find(|(lo, hi, _)| *lo <= n && n <= *hi).map(|a| a.2)
}

fn is_letter(c: char) -> bool {
    matches!(cat(c), G::UppercaseLetter | G::LowercaseLetter | G::TitlecaseLetter | G::ModifierLetter | G::OtherLetter)
}

fn is_mark(c: char) -> bool {
    matches!(cat(c), G::NonspacingMark | G::SpacingMark | G::EnclosingMark)
}

fn allowed(c: char) -> bool {
    if SYMBOLS.contains(c) || c.is_ascii_digit() {
        return true;
    }
    match script(c) {
        Some(s) => is_letter(c) || (is_mark(c) && (s == "devanagari" || s == "thai")),
        None => false,
    }
}

fn leet(c: char) -> char {
    match c {
        '0' => 'o', '1' => 'i', '3' => 'e', '4' => 'a', '5' => 's', '7' => 't', '8' => 'b', '9' => 'g',
        '@' => 'a', '$' => 's', '!' => 'i', '|' => 'i', '+' => 't',
        x => x,
    }
}

/// lower-case, look-alikes to letters, runs of 3 or more of one character shrink to one
fn norm(s: &str) -> String {
    let t: Vec<char> = s.to_lowercase().chars().map(leet).collect();
    let mut out = String::new();
    let mut i = 0;
    while i < t.len() {
        let mut j = i;
        while j < t.len() && t[j] == t[i] && t[i] != '\n' {
            j += 1;
        }
        if j - i >= 3 {
            out.push(t[i]);
            i = j;
        } else {
            out.push(t[i]);
            i += 1;
        }
    }
    out
}

fn stacked(name: &str) -> bool {
    let mut run = 0;
    for c in name.chars() {
        run = if is_mark(c) { run + 1 } else { 0 };
        if run > 2 {
            return true;
        }
    }
    false
}

fn symbol_run(name: &str) -> bool {
    let mut run = 0;
    for c in name.chars() {
        run = if ".,[]()-".contains(c) { run + 1 } else { 0 };
        if run >= 3 {
            return true;
        }
    }
    false
}

/// None when the name is fine, else the message for the player
pub fn name_problem(name: &str) -> Option<String> {
    let name: String = name.nfc().collect();
    let n = name.chars().count();
    if !(MIN_LEN..=MAX_LEN).contains(&n) || !name.chars().all(allowed) || stacked(&name) {
        return Some(format!("Name: {}", RULE));
    }
    let scripts: std::collections::HashSet<Option<&str>> = name.chars().map(script).collect();
    if ["latin", "greek", "cyrillic"].iter().filter(|s| scripts.contains(&Some(**s))).count() > 1 {
        return Some("Use one alphabet in your company name".to_string());
    }
    if name.contains("  ") || name != name.trim_matches(|c: char| c.is_whitespace()) {
        return Some("No double spaces or spaces at the start or end".to_string());
    }
    if !name.chars().any(is_letter) {
        return Some("The name needs at least one letter".to_string());
    }
    if symbol_run(&name) {
        return Some("Too many symbols in a row".to_string());
    }
    let lower = name.to_lowercase();
    let kept: String = lower.chars().filter(|c| c.is_ascii_lowercase() || c.is_ascii_digit() || "@$!|+".contains(*c)).collect();
    let flat = norm(&kept);
    let normed = norm(&name);
    let tokens: Vec<&str> = normed.split(|c: char| !c.is_ascii_lowercase()).filter(|t| !t.is_empty()).collect();
    let bad = ANYWHERE.iter().any(|w| flat.contains(&norm(w)))
        || WHOLE.iter().any(|w| tokens.contains(&norm(w).as_str()))
        || lower.contains("kkk");
    if bad {
        return Some("This name is not allowed. Rude or misleading names are not accepted, and accounts with such names can be banned or deleted.".to_string());
    }
    None
}

/// {"key", "params"} for an error answer
pub fn problem_fields(problem: &str) -> serde_json::Value {
    use serde_json::json;
    if problem.starts_with("Name: ") {
        return json!({"key": "name_rule", "params": {"rule": RULE}});
    }
    if problem.starts_with("This name is not allowed") {
        return json!({"key": "name_not_allowed"});
    }
    let k = match problem {
        "Use one alphabet in your company name" => "name_one_alphabet",
        "No double spaces or spaces at the start or end" => "name_spaces",
        "The name needs at least one letter" => "name_needs_letter",
        "Too many symbols in a row" => "name_symbols_in_row",
        _ => "name_problem",
    };
    json!({"key": k})
}
