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
    assert(widgets_wizard::wizard_diagnostic(0) == "ok");
    assert(widgets_wizard::wizard_diagnostic(1) == "wizard_disabled");
    assert(widgets_wizard::wizard_diagnostic(2) == "invalid_wizard_bounds");
    assert(widgets_wizard::wizard_diagnostic(3) == "current_step_invalid");
    assert(widgets_wizard::wizard_diagnostic(4) == "wizard_already_completed");
    assert(widgets_wizard::wizard_diagnostic(99) == "unknown_error");
    var cov_s_1 = widgets_wizard::WizardState { step: 0, total_steps: 2, completed: false, disabled: true };
    let cov_r_1 = widgets_wizard::next_page(cov_s_1, true);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = widgets_wizard::WizardState { step: 0, total_steps: 0, completed: false, disabled: false };
    let cov_r_2 = widgets_wizard::next_page(cov_s_2, true);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    var cov_s_3 = widgets_wizard::WizardState { step: 0, total_steps: 2, completed: true, disabled: false };
    let cov_r_3 = widgets_wizard::next_page(cov_s_3, true);
    assert(!cov_r_3.ok && cov_r_3.rc == 4);
    print("E2E OK");
}
