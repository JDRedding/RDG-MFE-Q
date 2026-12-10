# RSE-2.1: Relational Skeleton AST Schema

## Abstract

RSE-2.1 defines the canonical intermediate representation (IR) used between Relational Skeleton Extraction (RSE) and Relational Dynamic Geometry Algebra (RDGA) construction.

The purpose of RSE-2.1 is to:

```text
1. Normalize Lean artifacts.

2. Preserve relational structure.

3. Separate structural content from proof machinery.

4. Provide a stable target for RDGA construction.

5. Provide projection inputs for:
   SID → PED → Q → Γ → MFE → RME → AUT
```

RSE-2.1 functions as the canonical Lean-to-RDGA interchange format.

---

# Position in the Pipeline

```text
Lean Artifact
       ↓
     RSE-1
       ↓
     RSE-2.1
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

# Root Schema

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
 Dyn
)
```

Variables:

```text
L    = Lean Artifact

O    = Object Set

R    = Relation Set

M    = Mapping Set

C    = Constraint Set

D    = Dependency Set

W    = Proof Witness Set

Dyn  = Dynamics Set
```

---

# Object Schema

## Definition

Objects represent extracted Lean entities.

Sources:

```lean
Type
structure
inductive
class
constant
```

---

## Object

```text
Object

id                  : ObjectId

name                : String

kind                : ObjectKind

source              : LeanName

attributes          : AttributeSet

left                : ObjectId?

right               : ObjectId?

kroneckerCandidate  : Bool
```

---

## ObjectKind

```text
Type

Structure

Inductive

Class

Constant

Product
```

---

## Product Objects

Lean:

```lean
A × B
```

produces:

```text
Object
(
 id = A×B,

 kind = Product,

 left = A,

 right = B,

 kroneckerCandidate = true
)
```

Interpretation:

```text
Candidate RDGA Product Space

Potential Kronecker Object
```

---

# Relation Schema

## Definition

Relations represent predicates and relational declarations.

Sources:

```lean
A → B → Prop

inductive relations

logical predicates
```

---

## Relation

```text
Relation

id                  : RelationId

name                : String

domain              : Set ObjectId

codomain            : Set ObjectId

arity               : Nat

source              : LeanName

properties          : RelationPropertySet
```

---

## Relation Properties

```text
Symmetric

Reflexive

Transitive

Equivalence

Unknown
```

---

## RDGA Form

```math
R \subseteq A \times B
```

---

# Mapping Schema

## Definition

Mappings represent Lean functions.

Sources:

```lean
f : A → B
```

---

## Mapping

```text
Mapping

id                  : MappingId

name                : String

domain              : ObjectId

codomain            : ObjectId

properties          : MappingPropertySet

source              : LeanName
```

---

## MappingProperty

```text
Unknown

ProvablyTotal

ProvablyInjective

ProvablySurjective

ProvablyBijective
```

---

## Rationale

Avoid:

```text
injective = false
```

when the property has merely not been evaluated.

Use:

```text
Unknown
```

until verification occurs.

---

## RDGA Form

```math
f \subseteq A \times B
```

Candidate mapping rule:

```math
f^T · f \subseteq I_A
```

---

# Constraint Schema

## Definition

Constraints represent admissibility requirements.

Sources:

```lean
Prop

Subtype

Class Law

Theorem

Lemma

Axiom
```

---

## Constraint

```text
Constraint

id                  : ConstraintId

name                : String

predicate           : Expression

origin              : ConstraintOrigin

source              : LeanName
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

# Class Schema

## Definition

Classes are decomposed into:

```text
Object Component

Constraint Component
```

---

## ClassObject

```text
ClassObject

id                  : ObjectId

fields              : List MappingId

constraints         : List ConstraintId
```

---

## Example

Lean:

```lean
class MetricSpace where
  dist : α → α → Nat
```

produces:

```text
Object(MetricSpace)

ClassObject
(
 fields =
 {
   dist
 },

 constraints =
 {
 }
)
```

Later theorem extraction populates:

```text
constraints
```

with law identifiers.

---

# Dependency Schema

## Definition

Dependencies represent statement-level structure.

---

## Dependency

```text
Dependency

id                  : DependencyId

source              : Identifier

target              : Identifier

kind                : DependencyKind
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

## Examples

```text
Depends(distance,MetricSpace)

Depends(TheoremA,DefinitionB)

Depends(ModuleX,ModuleY)
```

---

# ProofWitness Schema

## Definition

ProofWitness captures derivation metadata.

ProofWitnesses never enter RDGA.

ProofWitnesses never enter SID.

---

## ProofWitness

```text
ProofWitness

id                  : WitnessId

source              : Identifier

tactics             : List Tactic

references          : List Identifier
```

---

## Example

Lean:

```lean
by
  simp
  omega
```

becomes:

```text
ProofWitness
(
 tactics =
 {
   simp,
   omega
 }
)
```

---

# Dynamics Schema

## Definition

Dynamics capture closure-generating structures.

They form the seed set for D-mode.

---

## Dynamics

```text
Dynamics

id                  : DynamicId

kind                : DynamicKind

objects             : Set ObjectId

relations           : Set RelationId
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

produces:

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

produces:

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

produces:

```text
Dynamics
(
 kind = Composition
)
```

---

# Skeleton Assembly

```text
RelationalSkeleton
(
 Objects,
 Relations,
 Mappings,
 Constraints,
 Dependencies,
 ProofWitnesses,
 Dyn
)
```

This structure is the canonical output of RSE-1 extraction.

---

# RDGA Construction Contract

RSE-2.1 must supply enough information to build:

```text
Domain

Codomain

Identity

Converse

Composition

Kronecker

Strict Fork

Strict Join
```

without consulting Lean source again.

---

# SID Projection Contract

Given:

```text
RelationalSkeleton
```

construct:

```text
SID = (S,I,D)
```

where:

```text
S =
   Objects
```

```text
I =
   Relations
   Mappings
   Dependencies
```

```text
D =
   Dyn
   + Composition
   + Closure
   + Recursion
```

---

# PED Projection Contract

Default:

```text
PED = 1
```

unless explicitly extracted from:

```text
weight

cost

capacity

measure

probability

score
```

fields.

---

# Q Projection Contract

Constraints become:

```text
Q-Admissibility Objects
```

such that:

```text
Admit(x)
iff
P(x)
```

---

# RME Promotion Contract

Promote:

```text
Constraint(P)
```

into:

```text
RME(P)
```

when:

```text
P expresses

Persistence
Stability
Fixed Points
Evolutionary Constraints
```

---

# AUT Promotion Contract

Promote:

```text
Constraint(P)
```

into:

```text
AUT(P)
```

when:

```text
P expresses

Symmetry
Equivariance
Automorphism Preservation
Renaming Invariance
```

---

# Fundamental Symbols

```text
L        = Lean Artifact

O        = Object Set

R        = Relation Set

M        = Mapping Set

C        = Constraint Set

D        = Dependency Set

W        = Proof Witness Set

Dyn      = Dynamics Set

A,B,C    = Domains

R,S      = Relations

f,g      = Mappings

P        = Predicate

w        = Weight

F        = Flux Channel

Δ        = Local Transition

φ        = Automorphism
```

---

# Canonical Pipeline

```text
Lean
  ↓
RSE-1
  ↓
RSE-2.1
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

# Status

```text
RSE-2.1

Purpose:
  Canonical Relational Skeleton AST

Role:
  Lean → RDGA Intermediate Representation

Input:
  Lean 4 Artifacts

Output:
  RDGA Construction Graph

Status:
  Draft Schema

Readiness:
  Suitable For Prototype Implementation
```
