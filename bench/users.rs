// bench/users.rs - the same GET /users page, in Rust. No crates.
use std::io::{BufWriter, Write};

fn escape(s: &str) -> String {
    s.replace('&', "&amp;").replace('<', "&lt;").replace('>', "&gt;")
        .replace('"', "&quot;").replace('\'', "&#039;")
}

// One line written by BASIC's WRITE #: 1,"Name","email","date"
fn fields(line: &str) -> Vec<String> {
    let (mut out, mut cur, mut quoted) = (Vec::new(), String::new(), false);
    for c in line.chars() {
        match c {
            '"' => quoted = !quoted,
            ',' if !quoted => out.push(std::mem::take(&mut cur)),
            _ => cur.push(c),
        }
    }
    out.push(cur);
    out
}

fn main() {
    let path = std::env::var("DB_DATABASE").unwrap() + "/users.dat";
    let data = std::fs::read_to_string(path).unwrap();
    let mut rows = String::new();
    let mut n = 0;
    for line in data.lines().filter(|l| !l.trim().is_empty()) {
        let r = fields(line.trim_end_matches('\r'));
        let id = escape(&r[0]);
        rows += &format!("<tr><td>{id}</td><td><a href=\"/users/{id}\">{}</a></td><td>{}</td></tr>\n",
                         escape(&r[1]), escape(&r[2]));
        n += 1;
    }
    let mut w = BufWriter::new(std::io::stdout().lock());
    write!(w, "Content-Type: text/html; charset=utf-8\n\n").unwrap();
    write!(w, "<!DOCTYPE html><html><body><p>{n} RECORDS FOUND</p><table>{rows}</table>").unwrap();
    write!(w, "<form method=\"POST\" action=\"/users\"><input type=\"hidden\" name=\"_token\" value=\"x\"></form><p>READY.</p></body></html>\n").unwrap();
}
