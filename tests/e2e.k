import std;
import widgets_tree from "..";

fn main() {
    var t = widgets_tree::TreeState { node_count: 6, selected: 0, emitted: 0 };
    let r = widgets_tree::select_node(t, 2, 0, 63);
    assert(r.ok && r.selected == 2 && r.emitted && t.emitted == 1);

    // Node 3 disabled (bit 3 = 8)
    let e = widgets_tree::select_node(t, 3, 8, 63);
    assert(!e.ok && e.rc == 2 && !e.emitted && t.selected == 2 && t.emitted == 1);
    assert(widgets_tree::tree_diagnostic(e.rc) == "node_disabled");

    // Re-selecting current node emits no duplicate change
    let r2 = widgets_tree::select_node(t, 2, 8, 63);
    assert(r2.ok && !r2.emitted && t.emitted == 1);
    print("E2E OK");
}
