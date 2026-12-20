import std;
import widgets_wizard from "..";

fn main() {
    var w = widgets_wizard::WizardState { step: 0, total_steps: 2, completed: false, disabled: false };
    let r1 = widgets_wizard::next_page(w, true);
    assert(r1.ok && r1.step == 1 && !r1.completed);

    let inv = widgets_wizard::next_page(w, false);
    assert(!inv.ok && inv.rc == 3 && !w.completed);
    assert(widgets_wizard::wizard_diagnostic(inv.rc) == "current_step_invalid");

    let r2 = widgets_wizard::next_page(w, true);
    assert(r2.ok && r2.completed && w.completed);
    print("E2E OK");
}
