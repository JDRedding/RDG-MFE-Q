# RDC-1.2: RDGA Construction Rules

## Abstract

RDC-1.2 defines the formal backend transformation from an RSE-2.1 `RelationalSkeleton` into a self-contained Relational Dynamic Geometry Algebra (RDGA) artifact.

The purpose of RDC-1.2 is to construct a complete relational algebra representation that preserves structural content extracted from Lean while remaining independent of proof mechanics.

The resulting RDGA artifact shall contain sufficient information to support:

```text
SID
PED
Q
Γ
MFE
RME
AUT
```

without consulting the original Lean source artifact.

---

# Position in the Pipeline

```text
Lean Artifact
      ↓
   RSE-1
      ↓
   RSE-2.1
      ↓
   RDC-1.2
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

# Construction Input

Input:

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

Mandatory invariant:

```text
ProofWitnesses ∉ RDGA
```

Proof witnesses are extraction metadata only.

---

# Core Variables

```text
A,B,C,D       = Domains

R,S,T         = Relations

f,g,h         = Mappings

I_A           = Identity(A)

I_B           = Identity(B)

dom(R)        = Domain Relation

cod(R)        = Codomain Relation

φ             = Automorphism
```

---

# Core RDGA Types

RDC-1.2 explicitly distinguishes:

```text
RDGAObject

RDGARelation

RDGAMapping

RDGAConstraint

RDGADependency

RDGAClosure
```

Mappings remain relations mathematically but are represented separately within the implementation.

---

## Composite Construction Bundles

The following constructs are organizational and implementation-level bundles.

They are **not primitive RDGA types**.

Composite bundles are derived from primitive RDGA types and introduce no new algebraic operators.

---

### Primitive RDGA Types

The canonical primitive RDGA type system consists of:

```text
RDGAObject

RDGARelation

RDGAMapping

RDGAConstraint

RDGADependency

RDGAClosure
```

These are the only primitive algebraic entities constructed by RDC-1.2.

---

### Composite Construction Bundles

The following structures are derived organizational bundles:

```text
RDGAClass

RDGAClosureGraph
```

Composite bundles are built entirely from primitive RDGA types.

---

# RDGAClass

## Definition

`RDGAClass` is a bundle representing the relational content of a Lean class.

It is not a primitive algebraic object.

Formally:

```text
RDGAClass
=
(
 RDGAObject,
 FieldRelations,
 ConstraintRelations
)
```

Equivalently:

```text
RDGAClass

⊆

RDGAObject
+
RDGARelation*
+
RDGAConstraint*
```

where:

```text
* = zero or more
```

---

## Purpose

RDGAClass provides a convenient organizational structure for:

```text
Type Classes

Interfaces

Algebraic Structures

Capability Specifications
```

without extending the primitive RDGA ontology.

---

## Example

Lean:

```lean
class Group where
  mul : α → α → α
  one : α
  inv : α → α
```

Construct:

```text
RDGAObject(Group)

RDGARelation(mul)

RDGARelation(one)

RDGARelation(inv)
```

Bundle:

```text
RDGAClass
(
 Object = Group,

 Fields =
 {
   mul,
   one,
   inv
 },

 Constraints =
 {
 }
)
```

Subsequent theorem extraction may later add:

```text
Associativity

Identity

Inverse
```

constraints.

---

# RDGAClosureGraph

## Definition

`RDGAClosureGraph` is a derived structure used to organize closure and recursion information.

It is not a primitive algebraic object.

Formally:

```text
RDGAClosureGraph
=
(
 RDGAClosure,
 DependencyRelations,
 CompositionRelations
)
```

---

## Purpose

RDGAClosureGraph provides a unified representation of:

```text
Recursive Closures

Mutual Closures

Composition Chains

Dependency Cycles

Coupled Closures
```

without introducing new primitive types.

---

## Example

Given:

```lean
inductive Expr where
| Add : Expr → Expr → Expr
```

Construct:

```text
RDGAClosure(Expr)
```

and place within:

```text
RDGAClosureGraph
(
 Closures =
 {
   Expr
 }
)
```

---

## Mutual Closure Example

Given:

```lean
mutual

inductive A

inductive B
```

Construct:

```text
RDGAClosure(A)

RDGAClosure(B)

RDGADependency(A,B)

RDGADependency(B,A)
```

Bundle:

```text
RDGAClosureGraph
(
 Closures =
 {
   A,
   B
 },

 Dependencies =
 {
   A→B,
   B→A
 }
)
```

---

# Ontological Status

The primitive algebraic layer remains:

```text
RDGAObject

RDGARelation

RDGAMapping

RDGAConstraint

RDGADependency

RDGAClosure
```

Composite bundles are organizational constructs only:

```text
RDGAClass

RDGAClosureGraph
```

These bundles:

```text
Do not introduce new operators

Do not extend RDGA algebra

Do not alter projection semantics
```

They exist solely to organize primitive RDGA entities for construction, analysis, and projection.

---

# Updated Type Hierarchy

```text
Primitive Types

RDGAObject

RDGARelation

RDGAMapping

RDGAConstraint

RDGADependency

RDGAClosure
```

```text
Composite Types

RDGAClass

RDGAClosureGraph
```

---

# Construction Order

```text
RelationalSkeleton
      ↓

Primitive Construction

RDGAObject

RDGARelation

RDGAMapping

RDGAConstraint

RDGADependency

RDGAClosure

      ↓

Composite Bundling

RDGAClass

RDGAClosureGraph

      ↓

RDGA Artifact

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

This construction order preserves a strict separation between algebraic primitives and organizational structures.

---

# Rule RDC-1.1

## Object Construction

Input:

```text
Object(X)
```

Output:

```text
RDGAObject(X)
```

Example:

```text
Object(Point)
```

becomes:

```text
RDGAObject(Point)
```

---

# Rule RDC-1.2

## Product Object Construction

Input:

```text
Object
(
 kind = Product,

 left  = A,

 right = B,

 kroneckerCandidate = true
)
```

Output:

```text
RDGAObject(A×B)
```

and:

```text
KroneckerCandidate(A,B)
```

Interpretation:

```text
Product Space

Potential Kronecker Geometry
```

Associated product:

```math
A \times B
```

---

# Rule RDC-1.3

## Relation Construction

Input:

```text
Relation
(
 domain,
 codomain
)
```

Output:

```text
RDGARelation(R)
```

with:

```math
R \subseteq A \times B
```

Example:

```text
Relation(step)
```

produces:

```math
step \subseteq Node \times Node
```

---

# Rule RDC-1.4

## Mapping Construction

Input:

```text
Mapping(f)
```

Output:

```text
RDGAMapping(f)
```

with:

```math
f \subseteq A \times B
```

---

## Mapping Properties

RDC distinguishes between:

```text
Declared Properties
```

and:

```text
Verified Properties
```

---

### Declared Properties

```text
DeclaredTotal

DeclaredInjective

DeclaredSurjective

DeclaredBijective
```

These are extraction claims.

---

### Verified Properties

```text
VerifiedTotal

VerifiedInjective

VerifiedSurjective

VerifiedBijective
```

These are established through analysis or theorem certification.

---

## Candidate Verification Rules

Injective:

```math
f^T \cdot f
\subseteq
I_A
```

Surjective:

```math
cod(f)
=
I_B
```

Bijective:

```math
f^T \cdot f
=
I_A
```

and

```math
f \cdot f^T
=
I_B
```

---

# Rule RDC-1.5

## Identity Construction

For every object:

```text
Object(A)
```

construct:

```math
I_A
```

defined by:

```math
I_A(a,a')
=
1
\iff
a=a'
```

---

# Rule RDC-1.6

## Converse Construction

For every relation:

```math
R \subseteq A \times B
```

construct:

```math
R^T
```

such that:

```math
aRb
\iff
bR^Ta
```

---

# Rule RDC-1.7

## Domain Construction

Construct:

```math
dom(R)
=
(R \cdot R^T)
\cap
I_A
```

Properties:

```math
dom(R)
\subseteq
I_A
```

Canonical representation:

```text
Diagonal Relation
```

Not:

```text
Carrier Set
```

---

# Rule RDC-1.8

## Codomain Construction

Construct:

```math
cod(R)
=
(R^T \cdot R)
\cap
I_B
```

Properties:

```math
cod(R)
\subseteq
I_B
```

Canonical representation:

```text
Diagonal Relation
```

Implementation convenience:

```text
CodElements(R)
```

may be derived from the support of:

```math
cod(R)
```

but is not the canonical RDGA representation.

---

# Rule RDC-1.9

## Composition Construction

Input:

```math
R \subseteq A \times B

S \subseteq B \times C
```

Construct:

```math
R \cdot S
```

defined by:

```math
a(R \cdot S)c

\iff

\exists b

(aRb \land bSc)
```

---

# Rule RDC-1.10

## Dependency Construction

Input:

```text
Dependency(X,Y)
```

Interpretation:

```text
X depends on Y
```

Canonical direction:

```text
X → Y
```

where:

```text
tail = dependent

head = dependency
```

Example:

```text
Depends(distance,MetricSpace)
```

becomes:

```text
distance → MetricSpace
```

meaning:

```text
distance requires MetricSpace
```

The dependency direction must remain invariant across:

```text
RSE

RDGA

SID
```

---

## Dependency Kinds

```text
Import

Module

Definition

TypeClass

Statement

Structural

Construction
```

---

# Rule RDC-1.11

## Kronecker Construction

Input:

```math
R \subseteq A \times B

S \subseteq C \times D
```

Construct:

```math
R \otimes S
```

defined by:

```math
(a,c)
(R \otimes S)
(b,d)

\iff

aRb
\land
cSd
```

Properties:

```math
dom(R \otimes S)
=
dom(R)
\times
dom(S)
```

```math
cod(R \otimes S)
=
cod(R)
\times
cod(S)
```

---

# Rule RDC-1.12

## Strict Fork Construction

Input:

```math
R \subseteq A \times B

S \subseteq A \times C
```

Construct:

```math
R \pitchfork S
```

defined by:

```math
a(R \pitchfork S)(b,c)

\iff

aRb
\land
aSc
```

Properties:

```math
dom(R \pitchfork S)
=
dom(R)
\cap
dom(S)
```

```math
cod(R \pitchfork S)
=
cod(R)
\times
cod(S)
```

---

# Rule RDC-1.13

## Strict Join Construction

Input:

```math
R \subseteq A \times B

S \subseteq C \times B
```

Construct:

```math
R \curlyvee S
```

defined by:

```math
(a,c)
(R \curlyvee S)
b

\iff

aRb
\land
cSb
```

Properties:

```math
dom(R \curlyvee S)
=
dom(R)
\times
dom(S)
```

```math
cod(R \curlyvee S)
=
cod(R)
\cap
cod(S)
```

---

# Rule RDC-1.14

## Recursive Closure Construction

Input:

```text
Dynamics
(
 kind = RecursiveClosure
)
```

Construct:

```text
RDGAClosure(X)
```

and annotate:

```text
D-Mode Seed
```

Example:

```lean
Expr → Expr → Expr
```

produces:

```text
Closure(Expr)
```

---

# Rule RDC-1.15

## Mutual Recursion Construction

Input:

```text
Dynamics
(
 kind = MutualRecursion
)
```

Construct:

```math
R_AB

R_BA
```

and:

```text
CoupledClosure(A,B)
```

Interpretation:

```text
Reciprocal Closure System
```

---

# Rule RDC-1.16

## Constraint Construction

Input:

```text
Constraint(P)
```

Construct:

```text
RDGAConstraint(P)
```

No mode promotion occurs in RDC.

Promotion belongs to later projection stages.

---

# Rule RDC-1.17

## Class Construction

Input:

```text
ClassObject
(
 fields,
 constraints
)
```

Construct:

```text
RDGAClass
```

containing:

```text
Object(ClassName)

Field Relations

Constraint Relations
```

Example:

```lean
class Group where

mul

one

inv
```

becomes:

```text
Group

mul

one

inv
```

together with all extracted constraint relations.

---

# Rule RDC-1.18

## Closure Graph Construction

Input:

```text
Dyn
```

Construct:

```text
RDGAClosureGraph
```

containing:

```text
Recursive Closures

Mutual Closures

Compositions

Dependency Cycles
```

This graph becomes the canonical source for D-mode recovery.

---

# Correctness Invariants

Every RDC-1.2 implementation shall preserve:

```text
Object Preservation

Relation Preservation

Mapping Preservation

Constraint Preservation

Dependency Preservation

Closure Preservation
```

Additionally:

```text
ProofWitnesses

∉

RDGA
```

must always hold.

---

# RDGA Output Contract

The final RDGA artifact shall contain:

```text
RDGAObjects

RDGARelations

RDGAMappings

RDGAConstraints

RDGADependencies

RDGAClosures

Domains

Codomains

Identities

Converses

Compositions

Kronecker Products

Strict Forks

Strict Joins
```

and must be sufficient for:

```text
SID

PED

Q

Γ

MFE

RME

AUT
```

projection without consulting the original Lean artifact.

---

# Canonical Pipeline

```text
Lean Artifact
      ↓
   RSE-1
      ↓
   RSE-2.1
      ↓
   RDC-1.2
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
RDC-1.2

Purpose:
  RDGA Construction Backend

Input:
  RSE-2.1 RelationalSkeleton

Output:
  Self-Contained RDGA Artifact

Role:
  Algebra Construction Layer

Readiness:
  Prototype Candidate

Dependency:
  RSE-2.1
```
