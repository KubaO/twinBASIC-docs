Filed as [twinbasic/twinbasic#2655](https://github.com/twinbasic/twinbasic/issues/2655).

## A form's UserControl is not created when the form is loaded again after Unload (BETA 1067)

**Describe the bug**
In BETA 1067 a form's UserControl is created the first time the form is loaded, and not when the form is loaded again after `Unload`: the control's `Initialize` event does not run the second time. The form itself loads with no error. `Set control = Form1.UC1_1` then raises error -2147467262, "No such interface supported", and `Form1.UC1_1.Value`, which reads a property of the control, raises error 91. The properties the form supplies, such as `Form1.UC1_1.Width`, still answer. BETA 1064 creates the control every time.

**To Reproduce**
Steps to reproduce the behavior:
1. Open `usercontrol-not-created-on-second-load.twinproj` (attached as `usercontrol-not-created-on-second-load.zip`) and run it. `Form1` holds one control, `UC1_1`, a user control of the project. `UC1` prints a line in its `Initialize` event and has one property, `Value`. `Sub Main` loads `Form1`, reads `Value` through a `UC1` variable, sets the variable to `Nothing` and unloads the form, twice.
2. See the DEBUG CONSOLE:

   ```
   UC1 Initialize
   load 1: Value 7
   load 2: error -2147467262 No such interface supported
   ```

**Expected behavior**
The control is created at each load, as in BETA 1064 and in VB6 (the VB6 project is attached as `usercontrol-not-created-on-second-load-vb6.zip`), which both print:

```
UC1 Initialize
load 1: Value 7
UC1 Initialize
load 2: Value 7
```

**Desktop:**
 - OS: Windows 10 Pro 22H2 (build 19045)
 - twinBASIC compiler version: BETA 1067, win32 and win64 (BETA 1064 is right; BETA 1065 and 1066 were not tried)

**Additional context**
What decides it is the other controls on the form:
- It happens when the UserControl is the only control, and when the only others are a `Label` or a second UserControl.
- It does not happen when the form also has a `TextBox`, before or after the UserControl in the form's list of controls.
- It happens with the UserControl's `CanGetFocus` False, and with its `TabStop` False on the form.

What does not reproduce it: a form that stays loaded; `Set Form1 = Nothing` after `Unload Form1`; a `New Form1` for each load. `Set Form1 = Nothing` after the `Unload` is a workaround.

The UserControl can be in the project or in a package. The controls of the packages VBCCR18 and VBFLXGRD18 fail in the same way, and a VBFlexGrid whose class is cut down to one property still does. In the VB package, the sources of BETA 1064 and 1067 differ in declarations, constants and helper procedures, and none of the differences is in the code that loads a form or creates its controls.

Severity: high. A form that is unloaded and shown again through its own name is common in VB6 code, and each UserControl on it is then missing.

<!-- Reproducer: bugs/usercontrol-not-created-on-second-load/ (mode run; the two "load" lines). Run on BETA 1067 and 1064, win32 and win64, and in VB6, under Drover, 2026-12-30. The other controls, the focus properties and the workarounds were tried on BETA 1067 win32 with tbrun probes, not kept. Met by the tbLauncher session as VBCCR18's and VBFLXGRD18's samples failing after the first of a batch: the samples harness unloads every form between samples (tbxUnloadForms, scripts/lib/example-run.mjs), so examples.bat on BETA 1067 reports failures in those two packages that say nothing about the samples. No page of the documentation mentions the defect. When fixed: remove this entry and its reproducer. -->
