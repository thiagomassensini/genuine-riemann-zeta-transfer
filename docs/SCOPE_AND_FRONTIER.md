# Scope and Frontier

## Kernel-checked here

- the camera-three normalization factor is nonzero on the open critical strip;
- the normalized Genuine continuation equals Mathlib's Riemann zeta there;
- their zero predicates are equivalent in both directions;
- direct Genuine zero confinement is equivalent to strong off-line Genuine
  nonvanishing;
- Genuine zero confinement is equivalent to Mathlib's official
  `RiemannHypothesis`;
- the proposition that every Genuine zero annihilates its transverse Genuine
  tilt relative to the fixed native carry shell is equivalent to Mathlib RH;
- a term proving that zero-to-tilt proposition promotes directly to Mathlib RH.

## Not kernel-checked here

There is no closed theorem of type

```lean
GenuineZerosAnnihilateCarryTilt 3 2
```

and consequently no closed theorem of type

```lean
RiemannHypothesis
```

in this repository.

The upstream Genuine energy theorem is evaluated at the already-native
parameter `1/2 + i t`. It proves exact native/Genuine zero identity on that
line and a unique structural atlas budget. It does not quantify over an
arbitrary complex zero and therefore cannot exclude additional off-line zeros.

Likewise, the upstream tilted-center theorem proves

```math
\mathcal C_{p,M}(s)=0
\quad\Longleftrightarrow\quad
\mathrm{Re}(s)=\frac12.
```

What is not yet supplied for an arbitrary Genuine zero is the antecedent
`C_{p,M}(s) = 0`, or an equivalent unconditional zero-to-center/zero-to-tilt
map. Existing certificate structures that contain this map as a field are
valid conditional interfaces, not constructions of the field.

## Admissible next work

The native operator itself does not leave the critical shell. The variable
tilt below belongs to the Genuine continuation and records departure from that
native geometry. A genuine closure must derive, for arbitrary `s` in the open
strip,

```math
G(s)=0
\quad\Longrightarrow\quad
\mathrm{Tilt}_3(\mathrm{Re}(s))=0
```

from independently proved data. The target implication must not appear as a
hypothesis, structure field, selected state, mass-compatibility premise, or
renamed nonvanishing assumption.
