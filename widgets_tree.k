namespace widgets_tree;

import std;
import .internal.widgets_tree_core;

struct TreeState {
    node_count: i64 = 8,
    selected:   i64 = -1,
    emitted:    i64 = 0,
}

struct SelectResult {
    ok:       bool = false,
    rc:       i64  = 0,
    selected: i64  = -1,
    emitted:  bool = false,
}

inline fn tree_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "node_out_of_range"; }
    if rc == 2 { return "node_disabled"; }
    if rc == 3 { return "node_collapsed_hidden"; }
    return "unknown_error";
}

inline fn select_node(tree: TreeState&, node_id: i64, disabled_mask: i64, visible_mask: i64) -> SelectResult {
    if tree.node_count <= 0 || tree.node_count > 16 || node_id < 0 || node_id >= tree.node_count {
        return SelectResult { ok: false, rc: 1, selected: tree.selected, emitted: false };
    }
    if widgets_tree_core::bit_set(disabled_mask, node_id) {
        return SelectResult { ok: false, rc: 2, selected: tree.selected, emitted: false };
    }
    if !widgets_tree_core::bit_set(visible_mask, node_id) {
        return SelectResult { ok: false, rc: 3, selected: tree.selected, emitted: false };
    }
    let changed = tree.selected != node_id;
    tree.selected = node_id;
    if changed { tree.emitted += 1; }
    return SelectResult { ok: true, rc: 0, selected: node_id, emitted: changed };
}
