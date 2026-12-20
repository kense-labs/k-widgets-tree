import std;
import widgets_tree from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn bit_on(mask: i64, idx: i64) -> bool {
    var b: i64 = 1;
    for _ in 0..idx { b = b * 2; }
    return ((mask / b) % 2) == 1;
}

fn main() {
    var idx: i64 = 0;
    for nid in 0..5 {
        for dm_i in 0..2 {
            for vm_i in 0..3 {
                let dm = if dm_i == 0 { 0 } else { 10 }; // bits 1,3 disabled
                let vm = if vm_i == 0 { 0 } else if vm_i == 1 { 7 } else { 15 };
                var t = widgets_tree::TreeState { node_count: 4, selected: 0, emitted: 0 };
                let in_range = nid >= 0 && nid < 4;
                let exp = in_range && !bit_on(dm, nid) && bit_on(vm, nid);
                let r = widgets_tree::select_node(t, nid, dm, vm);
                let post = if exp {
                    r.rc == 0 && t.selected == nid && r.emitted == (nid != 0) && t.emitted == (if nid != 0 { 1 } else { 0 })
                } else {
                    r.rc > 0 && !r.emitted && t.selected == 0 && t.emitted == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
