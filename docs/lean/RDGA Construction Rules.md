# RDC-1.1: RDGA Construction Rules

## Abstract

RDC-1.1 defines the formal construction rules that transform a validated RSE-2.1 `RelationalSkeleton` into a complete RDGA artifact.

RDC-1.1 serves as the backend specification connecting relational extraction to relational algebra construction.

```text
Lean
  ↓
RSE-1
  ↓
RSE-2.1
  ↓
RDC-1.1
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

The objective is to construct a self-contained RDGA representation sufficiently rich to support all downstream projections without consulting the original Lean source.

---

# Construction Inputs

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

Proof artifacts are preserved as metadata but never participate in:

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

construction.

---

# Core RDGA Variables

```text
A,B,C,D     = Domains

R,S,T       = Relations

f,g,h       = Mappings

I_A         = Identity(A)

I_B         = Identity(B)

dom(R)      = Domain Relation

cod(R)      = Codomain Relation

φ           = Automorphism
```

---

# RDGA Primitive Operators

```text
Identity

Converse

Composition

Domain

Codomain

Kronecker

Strict Fork

Strict Join
```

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

Examples:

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

```math
A \times B
```

and

```text
KroneckerCandidate(A,B)
```

Interpretation:

```text
Product Space

Potential Kronecker Geometry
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

```math
R \subseteq A \times B
```

Example:

```text
Relation(step)
```

becomes:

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

```math
f \subseteq A \times B
```

---

## Mapping Verification Layer

RDC does not infer mapping properties.

Instead:

```text
Declared Properties

Verified Properties
```

remain separate.

Example:

```text
DeclaredInjective
```

is not equivalent to:

```text
VerifiedInjective
```

Verification may later establish:

```math
f^T \cdot f
\subseteq
I_A
```

for injectivity-like behavior.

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

For every relation:

```math
R \subseteq A \times B
```

construct:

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

Interpretation:

```text
Diagonal Relation
```

not:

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

but is not part of canonical RDGA.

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

Canonical interpretation:

```text
X depends on Y
```

Arrow convention:

```text
X → Y
```

meaning:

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

Interpretation:

```text
distance requires MetricSpace
```

This convention is invariant across:

```text
RSE

RDGA

SID
```

---

## Dependency Kinds

```text
Import

Definition

TypeClass

Statement

Module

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

Shared domain.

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

Shared codomain.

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
ClosureObject(X)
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

No mode promotion occurs here.

Promotion belongs to:

```text
PED

Q

Γ

MFE

RME

AUT
```

projections.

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

consisting of:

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

plus associated constraint relations.

---

# Recursive Construction Contract

Input:

```text
Dyn
```

must generate:

```text
Closure Objects

Composition Graphs

Dependency Cycles

Mutual Closure Structures
```

sufficient for D-mode recovery.

---

# Correctness Invariants

Every RDC-1.1 implementation must preserve:

```text
Object Preservation

Relation Preservation

Mapping Preservation

Dependency Preservation

Constraint Preservation

Closure Preservation
```

Additionally:

```text
ProofWitnesses

∉

RDGA
```

must hold.

---

# RDGA Construction Output

The resulting RDGA artifact contains:

```text
Objects

Relations

Mappings

Domains

Codomains

Constraints

Dependencies

Identities

Converses

Compositions

Kronecker Products

Strict Forks

Strict Joins

Closure Objects
```

---

# Construction Contract

Given any valid:

```text
RelationalSkeleton
```

RDC-1.1 produces a complete RDGA artifact sufficient to support:

```text
SID

PED

Q

Γ

MFE

RME

AUT
```

without consulting the original Lean source.

---

# Canonical Pipeline

```text
Lean Artifact
      ↓
   RSE-1
      ↓
   RSE-2.1
      ↓
   RDC-1.1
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
RDC-1.1

Purpose:
  RDGA Construction Backend

Input:
  RSE-2.1 RelationalSkeleton

Output:
  Self-Contained RDGA Artifact

Role:
  Construction Layer Between
  Relational Skeletons
  and RDGA

Status:
  Draft Specification

Readiness:
  Candidate For Prototype Backend
```
