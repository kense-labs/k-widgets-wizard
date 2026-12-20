import std;
import widgets_wizard from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for dis in 0..2 {
        for st in 0..3 {
            for comp in 0..2 {
                for sv in 0..2 {
                    var w = widgets_wizard::WizardState { step: st, total_steps: 3, completed: comp == 1, disabled: dis == 1 };
                    let exp = dis == 0 && comp == 0 && sv == 1;
                    let r = widgets_wizard::next_page(w, sv == 1);
                    let post = if exp {
                        if st == 2 {
                            r.completed && w.completed && w.step == 2
                        } else {
                            !r.completed && !w.completed && w.step == st + 1
                        }
                    } else {
                        r.rc > 0 && w.step == st && w.completed == (comp == 1)
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
