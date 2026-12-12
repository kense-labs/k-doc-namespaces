import std;
import doc_namespaces from "..";
fn main() {
    let src = "<r xmlns='u&amp;v'><a xmlns=''><b/></a><c xml:lang='zh'/></r>";
    var u = str(""); var l = str(""); var off = 0;
    assert(doc_namespaces::resolve_name(src, 2, "", 3, u, l, off) == 0 && u.len == 0 && l[..] == "b");
    assert(doc_namespaces::resolve_name(src, 3, "", 3, u, l, off) == 0 && u[..] == "u&v" && l[..] == "bc");
    assert(doc_namespaces::namespaces_diagnostic(doc_namespaces::resolve_name("<p:x/>", 0, "", 1, u, l, off)) == "unbound prefix" && off == 1);
    assert(doc_namespaces::resolve_name("<r xmlns:a='u' xmlns:b='u' a:x='1' b:x='2'/>", 0, "", 1, u, l, off) == 3 && off == 35);
    assert(doc_namespaces::resolve_name("<r xmlns:xml='x'/>", 0, "", 1, u, l, off) == 7);
    assert(doc_namespaces::resolve_name("", 0, "", 1, u, l, off) == 1 && l[..] == "bc" && u[..] == "u&v");
    var a = str(""); var b = str(""); assert(doc_namespaces::resolve_name(src, 3, "xml:lang", 3, a, b, off) == 0 && a[..] == "http://www.w3.org/XML/1998/namespace" && b[..] == "lang");
    print("E2E OK");
}
