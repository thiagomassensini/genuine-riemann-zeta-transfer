# Theorem Registry

Release `0.1.0` contains three local public theorems. The machine-readable
source of truth is [`theorem-registry.json`](theorem-registry.json); CI checks
it against the Lean source and the ordered `#print axioms` audit.

All three declarations are concrete native-time consequences. The repository
contains no local generic confinement predicate or conditional bridge theorem.
