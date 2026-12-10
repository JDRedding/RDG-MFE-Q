# RSE-2: Relational Skeleton AST Specification

## Abstract

RSE-2 defines the canonical Abstract Syntax Tree (AST) for Relational Skeleton Extraction (RSE).

The purpose of RSE-2 is to provide a stable intermediate representation between Lean 4 source artifacts and RDGA construction.

RSE-2 serves as the canonical internal representation for:

```text
Lean
   ↓
RSE-1 Extraction
   ↓
RSE-2 AST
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

The AST is designed to preserve relational content while isolating proof-specific artifacts.

---

# Design Goals

The RSE-2 AST shall:

```text
1. Preserve structural content.

2. Preserve relational content.

3. Preserve dependency structure.

4. Preserve recursion and closure information.

5. Remain independent of proof tactics.

6. Serve as a stable RDGA construction target.
```

---

# AST Root

```text
RelationalSkeleton
```

Formal definition:

```text
RelationalSkeleton
=
(
 Objects,
 Relations,
 Mappings,
 Constraints,
 Dependencies,
 ProofWitnesses,
 Dynamics
)
```

---

# Global Variables

```text
L    = Lean Artifact

O    = Object Set

R    = Relation Set

M    = Mapping Set

C    = Constraint Set

D    = Dependency Set

W    = Proof Witness Set

Δ    = Dynamics Set
```

---

# Object Node

## Definition

```text
Object
```

Represents an extracted Lean object.

Sources:

```lean
Type

structure

inductive

class
```

---

## Schema

```text
Object

id          : Identifier

name        : String

kind        : ObjectKind

source      : LeanName

attributes  : AttributeSet
```

---

## ObjectKind

```text
Type

Structure

Inductive

Class

Constant
```

---

## Example

Lean:

```lean
structure Point
```

AST:

```text
Object
(
 id     = Point,
 kind   = Structure
)
```

---

# Relation Node

## Definition

```text
Relation
```

Represents predicates and relational declarations.

Sources:

```lean
A → B → Prop

inductive relations
```

---

## Schema

```text
Relation

id          : Identifier

name        : String

domain      : DomainSet

codomain    : CodomainSet

arity       : Nat

source      : LeanName
```

---

## RDGA Interpretation

```math
R ⊆ A × B
```

---

## Example

Lean:

```lean
step : Node → Node → Prop
```

AST:

```text
Relation
(
 id       = step,
 domain   = Node,
 codomain = Node
)
```

---

# Mapping Node

## Definition

```text
Mapping
```

Represents Lean functions.

Sources:

```lean
f : A → B
```

---

## Schema

```text
Mapping

id          : Identifier

name        : String

domain      : Object

codomain    : Object

total       : Bool

injective   : Bool

surjective  : Bool

bijective   : Bool
```

---

## RDGA Interpretation

```math
f ⊆ A × B
```

Mapping candidate:

```math
f^T · f ⊆ I_A
```

---

# Constraint Node

## Definition

```text
Constraint
```

Represents admissibility predicates.

Sources:

```lean
Prop

Subtype

class law

theorem

lemma

axiom
```

---

## Schema

```text
Constraint

id          : Identifier

name        : String

predicate   : Expression

origin      : ConstraintOrigin
```

---

## ConstraintOrigin

```text
Prop

Subtype

ClassLaw

Theorem

Lemma

Axiom
```

---

## Example

Lean:

```lean
{x : A // P x}
```

AST:

```text
Constraint
(
 predicate = P
)
```

---

# Dependency Node

## Definition

```text
Dependency
```

Represents statement-level structural dependencies.

Sources:

```lean
import

definition references

theorem references

typeclass references
```

---

## Schema

```text
Dependency

source      : Identifier

target      : Identifier

kind        : DependencyKind
```

---

## DependencyKind

```text
Import

Definition

TypeClass

Statement

Module
```

---

## Example

```text
Depends(distance,MetricSpace)
```

becomes:

```text
Dependency
(
 source = distance,
 target = MetricSpace
)
```

---

# ProofWitness Node

## Definition

```text
ProofWitness
```

Represents proof metadata.

Proof witnesses do not contribute RDGA structure.

Sources:

```lean
simp

rw

omega

linarith

aesop

constructor

cases
```

---

## Schema

```text
ProofWitness

source        : Identifier

tactics       : List Tactic

references    : List Identifier
```

---

## RDGA Status

```text
Excluded From SID

Excluded From RDGA

Witness Metadata Only
```

---

# Dynamics Node

## Definition

```text
Dynamics
```

Captures recursion, closure, and composition.

Dynamics populate D-mode during SID projection.

---

## Schema

```text
Dynamics

kind          : DynamicKind

objects       : ObjectSet

relations     : RelationSet
```

---

## DynamicKind

```text
RecursiveClosure

MutualRecursion

Composition

InductiveClosure

DependencyCycle
```

---

# RecursiveClosure

Example:

```lean
inductive Expr where
| Add : Expr → Expr → Expr
```

AST:

```text
Dynamics
(
 kind = RecursiveClosure,

 objects =
 {
   Expr
 }
)
```

---

# MutualRecursion

Example:

```lean
mutual

inductive A

inductive B
```

AST:

```text
Dynamics
(
 kind = MutualRecursion,

 objects =
 {
   A,
   B
 }
)
```

---

# Composition

Example:

```lean
def h := g ∘ f
```

AST:

```text
Dynamics
(
 kind = Composition
)
```

---

# Product Types

Lean:

```lean
A × B
```

produces:

```text
ProductObject(A,B)
```

with annotation:

```text
KroneckerCandidate = true
```

---

# Class Decomposition Rule

Classes produce both:

```text
Object
```

and

```text
Constraint
```

components.

Example:

```lean
class MetricSpace where
  dist : α → α → Nat
```

AST:

```text
Object(MetricSpace)

Constraint(
 requires(dist)
)
```

---

# Theorem Promotion Rules

Initial extraction:

```lean
theorem T : P
```

becomes:

```text
Constraint(P)
```

only.

Promotion occurs later.

---

## RME Promotion

If theorem expresses:

```text
Persistence

Fixed Point

Stability

Evolution Constraint
```

then:

```text
Constraint(P)
  ⇒
RME(P)
```

---

## AUT Promotion

If theorem expresses:

```text
Symmetry

Equivariance

Automorphism Preservation

Invariant Renaming
```

then:

```text
Constraint(P)
  ⇒
AUT(P)
```

---

# RSE-2 Assembly

The final AST:

```text
RelationalSkeleton
(
 Objects,
 Relations,
 Mappings,
 Constraints,
 Dependencies,
 ProofWitnesses,
 Dynamics
)
```

is the canonical target of:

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

---

# RDGA Construction Rule

Construct:

```text
RDGA(RelationalSkeleton)
```

using:

```text
Domain

Codomain

Identity

Converse

Composition

Kronecker

Fork

Join
```

---

# Projection Pipeline

```text
RelationalSkeleton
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
L     = Lean Artifact

O     = Objects

R     = Relations

M     = Mappings

C     = Constraints

SD    = Statement Dependencies

PD    = Proof Dependencies

D₀    = Closure Seeds

A,B,C = Domains

R,S   = Relations

f,g   = Mappings

P     = Predicate

Δ     = Dynamics

φ     = Automorphism
```

---

# Status

```text
RSE-2

Purpose:
  Canonical Relational Skeleton AST

Input:
  Lean 4 Artifacts

Output:
  RDGA Construction Target

Role:
  Intermediate Representation
  Between RSE-1 Extraction
  and RDGA Construction

Status:
  Candidate Specification
  For Prototype Implementation
```
