namespace widgets_wizard;

import std;
import .internal.widgets_wizard_core;

struct WizardState {
    step:        i64  = 0,
    total_steps: i64  = 3,
    completed:   bool = false,
    disabled:    bool = false,
}

struct StepResult {
    ok:        bool = false,
    rc:        i64  = 0,
    step:      i64  = 0,
    completed: bool = false,
}

inline fn wizard_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "wizard_disabled"; }
    if rc == 2 { return "invalid_wizard_bounds"; }
    if rc == 3 { return "current_step_invalid"; }
    if rc == 4 { return "wizard_already_completed"; }
    return "unknown_error";
}

inline fn next_page(w: WizardState&, step_valid: bool) -> StepResult {
    if w.disabled {
        return StepResult { ok: false, rc: 1, step: w.step, completed: w.completed };
    }
    if w.total_steps <= 0 || w.step < 0 || w.step >= w.total_steps {
        return StepResult { ok: false, rc: 2, step: w.step, completed: w.completed };
    }
    if w.completed {
        return StepResult { ok: false, rc: 4, step: w.step, completed: true };
    }
    if !step_valid {
        return StepResult { ok: false, rc: 3, step: w.step, completed: false };
    }
    if widgets_wizard_core::is_last_step(w.step, w.total_steps) {
        w.completed = true;
        return StepResult { ok: true, rc: 0, step: w.step, completed: true };
    }
    w.step += 1;
    return StepResult { ok: true, rc: 0, step: w.step, completed: false };
}
