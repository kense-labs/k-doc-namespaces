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
    // Exercise comments, PIs, CDATA, text + numeric/hex char refs, 2/3/4-byte UTF-8, invalid UTF-8, and diagnostics.
    let rich = "<?pi ok?><!-- note --><r xmlns='u&#65;&#x42;é中😀'><![CDATA[raw]]>text&#97;</r>";
    var ru = str(""); var rl = str("");
    assert(doc_namespaces::resolve_name(rich, 0, "", 3, ru, rl, off) == 0 && ru[..] == "uABé中😀" && rl[..] == "r");
    assert(doc_namespaces::resolve_name("\xff", 0, "", 1, ru, rl, off) == 4 && off == 0);
    assert(doc_namespaces::resolve_name("<r>\xc2\x41</r>", 0, "", 1, ru, rl, off) == 4);
    assert(doc_namespaces::resolve_name("<r>bad&bogus;</r>", 0, "", 1, ru, rl, off) == 4);
    assert(doc_namespaces::namespaces_diagnostic(0) == "ok" && doc_namespaces::namespaces_diagnostic(1) == "malformed markup" && doc_namespaces::namespaces_diagnostic(2) == "mismatched close" && doc_namespaces::namespaces_diagnostic(3) == "duplicate attribute" && doc_namespaces::namespaces_diagnostic(4) == "invalid character or reference" && doc_namespaces::namespaces_diagnostic(5) == "depth exceeded");
    assert(doc_namespaces::validate_namespaces(src, 3, off) == 0 && doc_namespaces::validate_namespaces("<p:x/>", 3, off) == 6);
    assert(doc_namespaces::local_name("p:item") == "item" && doc_namespaces::local_name("item") == "item");
    assert(doc_namespaces::prefix_of("p:item") == "p" && doc_namespaces::prefix_of("item") == "");
    print("E2E OK");
}
