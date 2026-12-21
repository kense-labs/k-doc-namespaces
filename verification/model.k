import std;
import doc_namespaces from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for pref in [true, false] { for outer in [true, false] { for inner in [true, false] { for id in 4 { for attr in [true, false] { for limit in 2..4 {
        let name = if pref { "p:x" } else { "x" }; let decl = if pref { " xmlns:p=" } else { " xmlns=" };
        var src = str("<r"); if outer { src.append(decl); src.append("'a'"); } src.append("><g"); if inner { src.append(decl); src.append("'b'"); }
        src.append("><"); src.append(name); src.push(32); src.append(name); src.append("='1'/></g><"); src.append(name); src.push(32); src.append(name); src.append("='2'/></r>");
        var u = str("!"); var l = str("!"); var off = 0; let rc = doc_namespaces::resolve_name(src, id, if attr { name } else { "" }, limit, u, l, off);
        let valid = limit == 3 && (!pref || outer) && (!attr || id >= 2);
        let want = if (attr && !pref) || (id < 2 && pref) { "!" } else if inner && (id == 1 || id == 2) { "!b" } else if outer { "!a" } else { "!" };
        let ok = if valid { u[..] == want && l[..] == (if id == 0 { "!r" } else if id == 1 { "!g" } else { "!x" }) } else { u.len == 1 && l.len == 1 && rc == (if limit == 2 { 5 } else if pref && !outer { 6 } else { 8 }) };
        law(k, valid, rc == 0, ok); k += 1;
    } } } } } }
    var off2 = 0;
    let vrc = doc_namespaces::validate_namespaces("<r xmlns:p='u'><p:x/></r>", 3, off2);
    law(k, true, vrc == 0, doc_namespaces::local_name("p:x") == "x" && doc_namespaces::prefix_of("p:x") == "p" && doc_namespaces::validate_namespaces("<p:x/>", 3, off2) == 6);
}
