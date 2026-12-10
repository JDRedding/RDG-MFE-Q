# RDG → Lean Lite (RL-1.0)

## Purpose

Transform an RDG representation into a Lean-compatible artifact.

```text
AUT
 ↓
RME
 ↓
MFE
 ↓
Γ
 ↓
Q
 ↓
PED
 ↓
SID
 ↓
RDGA
 ↓
Lean
```

---

## Core Variables

```text
S        = Structure
I        = Interaction
D        = Dynamics

O        = Objects
R        = Relations
M        = Mappings
C        = Constraints
Dep      = Dependencies
Cls      = Closures

A,B,C    = Domains
f,g,h    = Mappings
P        = Predicates
φ        = Automorphisms
```

---

## Step 1: Recover SID

Input:

```text
SID = (S,I,D)
```

Interpret:

```text
S = Objects

I = Relations
  + Mappings
  + Dependencies

D = Dynamics
  + Closure Structures
  + Composition Structures
```

---

## Step 2: Rebuild RDGA

Construct:

```text
RDGAObject
RDGARelation
RDGAMapping
RDGAConstraint
RDGADependency
RDGAClosure
```

Restore:

```text
Identity
Converse
Domain
Codomain
Composition
Kronecker
Fork
Join
```

Result:

```text
RDGA
```

---

## Step 3: Recover Skeleton

Construct:

```text
RelationalSkeleton
=
(
 Objects,
 Relations,
 Mappings,
 Constraints,
 Dependencies,
 Dynamics
)
```

Result:

```text
RS
```

---

## Step 4: Object Translation

```text
RDGAObject(X)
 →
structure X
```

or

```text
inductive X
```

depending on recovered closure information.

---

## Step 5: Relation Translation

```text
I(R)
 →
R : A → B → Prop
```

Example:

```text
Relation(step)
```

becomes:

```lean
step : Node → Node → Prop
```

---

## Step 6: Mapping Translation

```text
I(f)
```

becomes:

```lean
f : A → B
```

Attached properties become:

```text
Injective
Surjective
Bijective
```

theorems when available.

---

## Step 7: Constraint Translation

```text
Constraint(P)
```

becomes:

```lean
theorem T : P
```

or

```lean
axiom T : P
```

depending on provenance.

---

## Step 8: Dependency Translation

```text
X → Y
```

becomes:

```text
import Y
```

or

```text
reference Y
```

depending on dependency kind.

---

## Step 9: Closure Translation

```text
RDGAClosure(X)
```

becomes:

```lean
inductive X
```

or

```lean
def X
```

with recursive structure.

Mutual closures become:

```lean
mutual
  inductive A
  inductive B
end
```

---

## Step 10: Class Reconstruction

```text
RDGAClass
```

becomes:

```lean
class X where
```

with:

```text
Fields
Constraints
```

reconstructed from the bundle.

---

## Projection Principle

```text
Lean → RDG
```

need not be identical to:

```text
RDG → Lean
```

but should preserve:

```text
Objects
Relations
Mappings
Constraints
Dependencies
Dynamics
```

under admissible round-trip transformation.

---

## Round-Trip Goal

```text
Lean
 ↓
RDG
 ↓
Lean'
```

such that:

```text
RS(Lean)
=
RS(Lean')
```

and

```text
RDGA(Lean)
=
RDGA(Lean')
```

up to structural equivalence.

---

## Master Formula

```text
T_front
=
AUT(
 RME(
  MFE(
   Γ(
    Q(
     PED(
      SID(
       RDGA(
        RS(L)
       )
      )
     )
    )
   )
  )
 )
)
```

```text
T_back
=
Lean(
 RDGA(
  SID(
   PED(
    Q(
     Γ(
      MFE(
       RME(
        AUT(X)
       )
      )
     )
    )
   )
  )
 )
)
```

---

## Three-Line Summary

```text
Lean → RDG extracts structure.

RDG becomes the canonical representation.

RDG → Lean reconstructs an executable specification.
```
