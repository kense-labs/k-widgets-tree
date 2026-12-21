namespace widgets_tree_core;

inline fn bit_set(mask: i64, idx: i64) -> bool {
    return ((mask >> idx) & 1) == 1;
}
