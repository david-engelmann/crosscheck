# Retry budget report

The retry budget change is merged and its gate passed.

- CLAIM: the second test run passed every test [evidence: run passed in logs/gate.log == 12]
- CLAIM: the second test run failed none [evidence: run failed in logs/gate.log == 0]
- CLAIM: the gate exited cleanly [evidence: run exit in logs/gate.log == 0]
- CLAIM: the change merged [evidence: pr 41 state == merged]
- CLAIM: CI passed on the merged head [evidence: ci 3f9a1c07d2b4e6f8a0c1e3d5b7f9a2c4e6d8b0f1 state == success]
