namespace widgets_wizard_core;

inline fn is_last_step(cur: i64, total: i64) -> bool {
    return cur + 1 >= total;
}
