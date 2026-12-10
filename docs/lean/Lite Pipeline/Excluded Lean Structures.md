# Beyond RDG - Deliberately Excluded Lean Structures

## Abstract

RDG is designed to preserve relational structure while deliberately discarding construction-specific information. The Lean → RDG projection is therefore intentionally lossy. What remains is a relational representation sufficient for:

```text
RDGA
SID
PED
Q
Γ
MFE
RME
AUT
```

while information concerning proof construction, elaboration, and compilation history is excluded.

---

## Core Variables

```text
L        = Lean Artifact

R        = Relational Content
X        = Non-Relational Content

RS       = RelationalSkeleton
RDGA     = Relational Dynamic Geometry Algebra

S        = Structure
I        = Interaction
D        = Dynamics

O        = Objects
Rel      = Relations
M        = Mappings
C        = Constraints
Dep      = Dependencies
Cls      = Closures

Π_RDG    = Lean → RDGA Projection

φ        = Automorphism
Δ        = Transition
F        = Flux Channel
```

---

## Fundamental Principle

RDG is not a complete representation of Lean.

```text
RDG ≠ Lean
```

Likewise:

```text
RDG ≠ Proof Assistant State
```

RDG captures:

```text
Relational Structure
```

not:

```text
Construction History
```

---

## Information Partition

Let:

```text
L = R + X
```

where:

```text
R = Relational Content

X = Non-Relational Content
```

RDG preserves:

```text
R
```

and removes:

```text
X
```

---

## Preserved Structures

The following survive projection:

```text
Objects
Relations
Mappings
Constraints
Dependencies
Closures
```

Equivalently:

```text
R
=
(
 O,
 Rel,
 M,
 C,
 Dep,
 Cls
)
```

These form the basis of:

```text
RS
RDGA
SID
PED
Q
Γ
MFE
RME
AUT
```

---

## Removed Structures

The following are intentionally excluded:

```text
ProofWitnesses
Proof Scripts
Tactics
Lemma Chains
Proof Search State
Metavariables
Elaborator State
Parser State
Compiler State
Namespace Mechanics
Temporary Artifacts
Compilation Metadata
```

These belong to:

```text
Construction History
```

rather than:

```text
Relational Structure
```

---

## Projection Function

Define:

```text
Π_RDG
:
Lean → RDGA
```

The projection preserves relational content:

```text
Π_RDG(L)
=
RDGA
```

while discarding non-relational content.

---

## Non-Injective Property

The projection is intentionally non-injective.

There may exist:

```text
L₁ ≠ L₂
```

such that:

```text
Π_RDG(L₁)
=
Π_RDG(L₂)
```

Different Lean artifacts may produce identical RDGA representations when they encode the same relational structure.

---

## Quotient Interpretation

RDGA may be interpreted as a relational quotient.

Define:

```text
L₁ ~ L₂
```

iff:

```text
RS(L₁)
=
RS(L₂)
```

Then:

```text
RDGA
≈
Lean / ~
```

The RDGA artifact represents an equivalence class of structurally equivalent Lean artifacts.

---

## Compiler Analogy

```text
C Source
 ↓
LLVM
```

LLVM does not preserve:

```text
Comments
Formatting
Naming Choices
Author Intent
```

Similarly:

```text
Lean
 ↓
RDGA
```

does not preserve:

```text
Proof Scripts
Tactic Sequences
Proof Search Decisions
Derivation Paths
```

RDGA preserves:

```text
Relational Semantics
```

not:

```text
Construction Procedures
```

---

## Relational Boundary Principle

RDG preserves:

```text
What Exists
```

RDG does not preserve:

```text
How It Was Constructed
```

Equivalently:

```text
RDG captures being.

RDG does not capture becoming.
```

where:

```text
being
=
Objects
Relations
Constraints
Dependencies
Closures
```

and:

```text
becoming
=
Proofs
Tactics
Searches
Derivations
Construction Histories
```

---

## Round-Trip Consequence

The objective is not:

```text
Lean
 ↓
RDGA
 ↓
Lean'

where

Lean' = Lean
```

Instead:

```text
RS(Lean')
=
RS(Lean)
```

and:

```text
RDGA(Lean')
=
RDGA(Lean)
```

up to structural equivalence.

The reconstruction target is:

```text
Relational Equivalence
```

not:

```text
Textual Identity
```

---

## Beyond RDGA

The excluded information forms a separate layer of analysis.

Potential future domains include:

```text
Proof Dynamics
Proof Reconstruction
Elaboration Systems
Compiler Systems
Meta-Theory Systems
```

These lie beyond RDGA because they describe:

```text
Construction Processes
```

rather than:

```text
Relational Structure
```

---

## Fundamental Result

```text
RDG is intentionally lossy.

The loss is deliberate.

The removed information describes
construction history rather than
relational structure.

Therefore RDGA should be interpreted
as a relational quotient representation
of Lean artifacts rather than a complete
serialization of Lean itself.
```

---

## Three-Line Summary

```text
RDG preserves relational structure.

RDG discards construction history.

The omitted information belongs to a
different ontology than RDGA itself.
```
