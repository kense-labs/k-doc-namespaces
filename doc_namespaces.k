namespace doc_namespaces;
import std;
import .internal.markup;
import .internal.ns;
inline fn namespaces_diagnostic(rc: i64) -> const u8[:] { if rc == 6 { return "unbound prefix"; } if rc == 7 { return "reserved or empty namespace binding"; } if rc == 8 { return "unknown element or attribute"; } return markup::message(rc); }
// An empty attribute selects the element itself. Otherwise pass its lexical attribute name.
fn resolve_name(src: const u8[:], id: i64, attribute: const u8[:], limit: i64, uri: u8[>..]&, local: u8[>..]&, offset: i64&) -> i64 {
    var nodes: markup::Node[>..] = []; var attrs: markup::Attr[>..] = []; var events: markup::Event[>..] = []; var data = str("");
    let rc = markup::parse(src, limit, nodes, attrs, events, data, offset); if rc != 0 { return rc; }
    let err = ns::validate(src, nodes, attrs, data, offset); if err != 0 { return err; }
    if id < 0 || id >= nodes.len { return 8; }
    let n = nodes[id]; let attr = attribute.len > 0;
    if attr && (ns::declaration(attribute) || markup::attr(src, n, attrs, attribute) < 0) { offset = n.start; return 8; }
    let q = if attr { attribute } else { markup::name(src, n) };
    uri.append(ns::uri(src, nodes, attrs, data, id, q, attr)); local.append(ns::local(q)); return 0;
}

fn validate_namespaces(src: const u8[:], limit: i64, offset: i64&) -> i64 {
    var nodes: markup::Node[>..] = []; var attrs: markup::Attr[>..] = []; var events: markup::Event[>..] = []; var data = str("");
    let rc = markup::parse(src, limit, nodes, attrs, events, data, offset); if rc != 0 { return rc; }
    return ns::validate(src, nodes, attrs, data, offset);
}

inline fn local_name(qname: const u8[:]) -> const u8[:] {
    return ns::local(qname);
}

inline fn prefix_of(qname: const u8[:]) -> const u8[:] {
    let idx = find(qname, ":");
    if idx < 0 { return ""; }
    return qname[..idx];
}
