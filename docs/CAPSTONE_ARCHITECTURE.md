# Capstone Architecture

## 1. The budget precedes vanishing

The imported theorem
`existsUnique_optimalAtlasEnergyBudget` is quantified only by native phase
time:

```lean
theorem existsUnique_optimalAtlasEnergyBudget (time : ℝ) :
    ∃! C : ℝ, IsOptimalAtlasEnergyBudget time C
```

It has no zero hypothesis. The imported characterization
`isOptimalAtlasEnergyBudget_iff_eq_zero` additionally proves

```math
\mathrm{IsOptimalAtlasEnergyBudget}(t,C)
\quad\Longleftrightarrow\quad
C=0.
```

Therefore the unique optimal budget is already zero at every native phase
time.

## 2. Zero-specific statements are API doors

The upstream Genuine and native corollaries accept a zero hypothesis and then
invoke `existsUnique_optimalAtlasEnergyBudget time` directly. The hypotheses
are intentionally unused.

This repository adds the zeta spelling:

```lean
theorem riemannZetaZero_hasUniqueUniformAtlasEnergyBudget
    (time : ℝ)
    (_hzero : riemannZeta (nativeParameter time) = 0) :
    ∃! C : ℝ, IsOptimalAtlasEnergyBudget time C :=
  existsUnique_optimalAtlasEnergyBudget time
```

The formal causal reading is

```text
positional geometry -> unique zero budget
zeta zero on the native line -> inherits that existing budget
```

It is not

```text
zeta zero -> creates or forces the budget
```

## 3. Three notations, one zero predicate

The native theorem supplies

```math
N(t)
\quad\Longleftrightarrow\quad
G\left(\frac12+it\right)=0.
```

The analytic identity supplies

```math
G\left(\frac12+it\right)=0
\quad\Longleftrightarrow\quad
\zeta\left(\frac12+it\right)=0.
```

The local direct corollary consequently gives

```math
N(t)
\quad\Longleftrightarrow\quad
\zeta\left(\frac12+it\right)=0.
```

No conversion between different zero semantics occurs. These are equivalent
predicates obtained from literal identities already proved upstream.

## 4. The final conjunction

The final theorem records

```math
\left[
N(t)
\Longleftrightarrow
G\left(\frac12+it\right)=0
\right]
\land
\left[
G\left(\frac12+it\right)=0
\Longleftrightarrow
\zeta\left(\frac12+it\right)=0
\right]
\land
\left[
\exists!\,C,\ B(t,C)
\right].
```

Here `B(t,C)` is `IsOptimalAtlasEnergyBudget time C`, and the imported budget
theorem identifies its unique witness as `C = 0`.

## 5. What “one zero” means

The theorem is valid for every `time`, but it does not assert vanishing at
every time. It says that all three tests agree at the chosen time.

The phrase “one zero” means one shared zero predicate. It does not assert
existence or uniqueness of a real zero ordinate.

## 6. Dependency boundary

The local proof uses the concrete chain

```text
NativeGeometry -> Budget -> upstream Capstone
                                +
                  Genuine--zeta identity
                                |
                                v
                      local final capstone
```

The Green tilted-center module is not a premise of this particular
consolidation theorem.
