namespace widgets_tree_core;

fn bit_set(mask: i64, idx: i64) -> bool {
    var b: i64 = 1;
    for _ in 0..idx { b = b * 2; }
    return ((mask / b) % 2) == 1;
}
