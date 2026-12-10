# RSE-1.1: Relational Skeleton Extraction for Lean 4 Artifacts

## Abstract

This paper defines **Relational Skeleton Extraction (RSE-1.1)**, a formal procedure for converting Lean 4 artifacts into **Relational Dynamic Geometry Algebra (RDGA)** representations suitable for projection into the broader Relational Dynamic Geometry (RDG) framework.

The objective is not to translate Lean proofs into RDG structures directly. Instead, the objective is to extract the structural and relational content of a Lean artifact while isolating proof-specific machinery. The resulting relational skeleton serves as a normalized RDGA representation from which projections into SID, PED, Q, Γ, MFE, RME, and AUT may be performed.

This approach treats Lean artifacts as relational specifications rather than executable proof scripts.

---

# Ontological Position

Within the RDG framework:

```text
RDG  = ontology

RDGA = algebra
```

RSE does not construct RDG directly.

RSE first constructs RDGA.

Projection into SID, PED, Q, Γ, MFE, RME, and AUT occurs afterward.

```text
Lean
   ↓
Relational Skeleton Extraction
   ↓
RDGA
   ↓
SID
   ↓
PED
   ↓
Q
   ↓
Γ
   ↓
MFE
   ↓
RME
   ↓
AUT
```

---

# Relational Skeleton

For a Lean artifact:

```text
L
```

define:

```text
RS(L)
=
(
 O,
 R,
 M,
 C,
 SD,
 PD,
 D₀
)
```

where:

```text
O   = Objects

R   = Relations

M   = Mappings

C   = Constraints

SD  = Statement Dependencies

PD  = Proof Dependencies

D₀  = Closure / Recursion Seeds
```

The relational skeleton is the canonical extraction target.

---

# Extraction Principles

The transpiler retains structural content and isolates proof machinery.

Keep:

```text
Objects
Relations
Mappings
Constraints
Statement Dependencies
Recursion Information
```

Isolate:

```text
Proof Tactics
Proof Scripts
Elaborator Artifacts
```

---

# Object Extraction

## Source Constructs

```lean
Type

structure

inductive

class
```

## Extraction Rule

```text
Object(X)
```

Examples:

```lean
structure Point
```

becomes:

```text
Object(Point)
```

```lean
inductive Expr
```

becomes:

```text
Object(Expr)
```

---

# Class Extraction

Classes possess dual character.

A class simultaneously contributes:

```text
Object Component
Constraint Component
```

Example:

```lean
class MetricSpace where
  dist : α → α → Nat
```

Extraction:

```text
Object(MetricSpace)

Constraint(
  requires(dist)
)
```

Formal rule:

```text
class
  ⇒
Object(X)
+
ConstraintSet(X)
```

---

# Relation Extraction

## Source Constructs

```lean
A → B → Prop

inductive relations

predicates
```

## Extraction Rule

```math
R \subseteq A \times B
```

Variables:

```text
A,B = domains

R   = relation
```

Example:

```lean
step : Node → Node → Prop
```

becomes:

```text
Relation(step)

step ⊆ Node × Node
```

---

# Mapping Extraction

## Source Constructs

```lean
f : A → B
```

## Extraction Rule

```text
Mapping(f)
```

RDGA representation:

```math
f \subseteq A \times B
```

Variables:

```text
A = domain

B = codomain

f = mapping
```

Candidate mapping condition:

```math
f^T \cdot f \subseteq I_A
```

where:

```math
I_A
```

is the identity relation over the domain.

---

# Constraint Extraction

## Source Constructs

```lean
Prop

Subtype

theorem

lemma

axiom

class requirements
```

## Extraction Rule

```text
Constraint(P)
```

Variables:

```text
P = admissibility predicate
```

Example:

```lean
{x : A // P x}
```

becomes:

```text
Constraint(P)
```

---

# Theorem Extraction

Theorems, lemmas, and axioms initially enter the skeleton only as constraints.

Example:

```lean
theorem T : P
```

becomes:

```text
Constraint(P)
```

The theorem is not immediately promoted to a higher mode.

Promotion occurs later through projection.

---

# Dependency Extraction

## Statement Dependencies

Extract:

```lean
import

definition references

theorem statement references

typeclass references
```

Example:

```text
Depends(distance,MetricSpace)
```

Statement dependencies become structural edges.

```text
SD = Statement Dependencies
```

---

## Proof Dependencies

Extract:

```lean
simp

rw

omega

linarith

aesop

constructor

cases
```

as:

```text
Witness Metadata
```

These are not structural relations.

```text
PD = Proof Dependencies
```

Proof dependencies remain derivation records.

---

# Recursive Extraction

Recursive structures produce closure seeds.

Example:

```lean
inductive Expr where
| Add : Expr → Expr → Expr
```

Extraction:

```text
Object(Expr)

Relation(Add)

RecursiveClosure(Expr)

D₀(Expr)
```

---

# Mutual Recursion Extraction

Example:

```lean
mutual

inductive A

inductive B
```

Extraction:

```text
Object(A)

Object(B)

Coupling(A,B)

D₀(A,B)
```

---

# Composition Extraction

Example:

```lean
def h := g ∘ f
```

Extraction:

```text
Mapping(f)

Mapping(g)

Composition(h,f,g)

D₀(h)
```

---

# Product-Type Rule

Lean products:

```lean
A × B
```

are interpreted as candidate product geometries.

Variables:

```text
A,B = domains
```

Default interpretation:

```text
Kronecker Candidate
```

rather than merely:

```text
Pair(A,B)
```

using the RDGA product operator:

```math
R \otimes S
```

with:

```math
dom(R \otimes S)
=
dom(R) \times dom(S)
```

```math
cod(R \otimes S)
=
cod(R) \times cod(S)
```

---

# RDGA Construction

Construct:

```text
RDGA(L)
```

from:

```text
Objects

Relations

Mappings

Constraints

Dependencies

Closure Seeds
```

using:

```text
Domain

Codomain

Composition

Converse

Identity

Kronecker

Fork

Join
```

Variables:

```text
A,B,C = domains

R,S   = relations

f,g   = mappings
```

---

# SID Projection

Define:

```text
SID = (S,I,D)
```

where:

```text
S = Objects
```

```text
I = Relations
    Mappings
    Dependencies
```

```text
D = D₀
    + Composition
    + Closure
    + Recursion
```

Important:

```text
SID representation
≠
SID ontology
```

SID remains an ontological primitive within RDG.

---

# PED Projection

Default rule:

```text
PED = 1
```

No weights are inferred automatically.

Non-unit PED values are introduced only when the Lean artifact explicitly contains:

```text
weight

probability

cost

capacity

measure

score
```

Variables:

```text
w = weight

PED(R) = evaluation field
```

---

# Q Projection

Constraints become admissibility objects.

```text
Constraint(P)
```

becomes:

```text
Q(P)
```

Interpretation:

```math
Admit(x)
\iff
P(x)
```

---

# Γ Projection

Γ performs coarse-graining.

Large systems may be compressed while preserving admissible structure.

Example:

```text
Expression System

Type System

Constraint System

Dependency System
```

---

# MFE Projection

Interpret local dynamics generated by:

```text
Composition

Recursion

Fork

Join

Kronecker
```

Variables:

```text
F = flux channel

P = polarity

Δ = local transition
```

---

# RME Projection

Promote constraints expressing:

```text
Persistence

Fixed Points

Stability

Evolutionary Constraints
```

into RME structures.

Variables:

```text
S(t) = system state

RME = global evolution operator
```

Promotion rule:

```text
Constraint(P)
  ⇒
RME(P)
```

when P expresses long-term stability.

---

# AUT Projection

Promote constraints expressing:

```text
Symmetry

Equivariance

Automorphism Preservation

Renaming Invariance
```

into AUT structures.

Variables:

```text
φ = automorphism
```

Invariant requirement:

```math
φ(R) = R
```

Promotion rule:

```text
Constraint(P)
  ⇒
AUT(P)
```

when P expresses symmetry preservation.

---

# Projection Pipeline

```text
RS(L)
   ↓
RDGA
   ↓
SID
   ↓
PED
   ↓
Q
   ↓
Γ
   ↓
MFE
   ↓
RME
   ↓
AUT
```

Equivalent compositional form:

```text
SID = F_sid(RDGA)

PED = F_ped(SID)

Q   = F_q(PED)

Γ   = F_gamma(Q)

MFE = F_mfe(Γ)

RME = F_rme(MFE)

AUT = F_aut(RME)
```

---

# Fundamental Variables

```text
L    = Lean artifact

O    = Objects

R    = Relations

M    = Mappings

C    = Constraints

SD   = Statement Dependencies

PD   = Proof Dependencies

D₀   = Closure / Recursion Seed Set

A,B,C = Domains

R,S   = Relations

f,g   = Mappings

P     = Predicate

w     = PED Weight

F     = Flux Channel

Δ     = Local Transition

φ     = Automorphism
```

---

# Canonical Summary

```text
LEAN
  ↓
RSE

RS(L)
=
(
 O,
 R,
 M,
 C,
 SD,
 PD,
 D₀
)

Keep:
 O
 R
 M
 C
 SD
 D₀

Isolate:
 PD

Build:
 RDGA

Project:
 SID
  ↓
 PED
  ↓
 Q
  ↓
 Γ
  ↓
 MFE
  ↓
 RME
  ↓
 AUT
```

---

# Master Extraction Formula

```text
RS(L)
=
(
 Objects,
 Relations,
 Mappings,
 Constraints,
 StatementDependencies,
 ProofDependencies,
 ClosureSeeds
)
```

```text
T_RDGA(L)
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

## Status

```text
RSE-1.1

Changes:
  • Explicit class decomposition
  • Theorem promotion rules
  • Explicit projection ordering
  • D₀ extraction layer
  • Recursive and mutual closure handling

Status:
  Candidate for implementation prototype
```
