# RDC-1: RDGA Construction Rules

## Abstract

RDC-1 defines the formal construction rules that transform a validated RSE-2.1 Relational Skeleton into a Relational Dynamic Geometry Algebra (RDGA) artifact.

RDC-1 acts as the backend specification for the Lean→RSE→RDGA pipeline.

```text
Lean
  ↓
RSE-1
  ↓
RSE-2.1
  ↓
RDC-1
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

The purpose of RDC-1 is to define:

```text
Object Construction

Relation Construction

Mapping Construction

Domain Construction

Codomain Construction

Composition Construction

Converse Construction

Kronecker Construction

Strict Fork Construction

Strict Join Construction

Closure Construction
```

from RSE-2.1 nodes.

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

ProofWitnesses are ignored.

```text
ProofWitnesses ∉ RDGA
```

---

# RDGA Core Objects

Variables:

```text
A,B,C,D = Domains

R,S,T   = Relations

f,g,h   = Mappings

I_A     = Identity(A)

I_B     = Identity(B)
```

Core operators:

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

## Product Objects

Input:

```text
Object
(
 kind = Product,

 left  = A,

 right = B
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

---

# Rule RDC-1.2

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

Construction:

```text
Relation
      ↓
RDGARelation
```

Example:

```text
step
```

becomes:

```math
step \subseteq Node \times Node
```

---

# Rule RDC-1.3

## Mapping Construction

Input:

```text
Mapping(f)
```

Output:

```math
f \subseteq A \times B
```

Additional structure:

```math
f^T \cdot f
```

Property checks:

```math
f^T \cdot f \subseteq I_A
```

candidate injectivity:

```math
f \cdot f^T \subseteq I_B
```

candidate surjectivity:

```math
cod(f) = I_B
```

candidate bijectivity:

```math
f^T \cdot f = I_A

f \cdot f^T = I_B
```

---

# Rule RDC-1.4

## Identity Construction

For every object:

```text
Object(A)
```

construct:

```math
I_A
```

Identity relation:

```math
I_A(a,a')
=
1
\iff
a=a'
```

---

# Rule RDC-1.5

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

# Rule RDC-1.6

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

Output:

```math
dom(R)
\subseteq
I_A
```

---

# Rule RDC-1.7

## Codomain Construction

Construct:

```math
cod(R)
=
(R^T \cdot R)
\cap
I_B
```

Output:

```math
cod(R)
\subseteq
I_B
```

---

# Rule RDC-1.8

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

such that:

```math
a(R\cdot S)c

\iff

\exists b

(aRb \land bSc)
```

---

# Rule RDC-1.9

## Dependency Construction

Input:

```text
Dependency(X,Y)
```

Construct:

```math
Depends(X,Y)
```

Dependencies are represented as RDGA relations.

Example:

```text
Depends(distance,MetricSpace)
```

becomes:

```math
distance
\rightarrow
MetricSpace
```

---

# Rule RDC-1.10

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
dom(R\otimes S)

=
dom(R)
\times
dom(S)
```

```math
cod(R\otimes S)

=
cod(R)
\times
cod(S)
```

---

# Rule RDC-1.11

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
a(R\pitchfork S)(b,c)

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

# Rule RDC-1.12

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
(R\curlyvee S)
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

# Rule RDC-1.13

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

# Rule RDC-1.14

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

# Rule RDC-1.15

## Constraint Construction

Input:

```text
Constraint(P)
```

Construct:

```text
RDGAConstraint(P)
```

No projection occurs here.

Constraint promotion belongs to later phases.

---

# Rule RDC-1.16

## Class Construction

Input:

```text
ClassObject
```

Construct:

```text
Object(ClassName)

FieldRelations

ConstraintRelations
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

plus later constraints.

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

# Correctness Invariants

Every RDGA artifact produced by RDC-1 must satisfy:

```text
Object Preservation

Relation Preservation

Dependency Preservation

Constraint Preservation

Closure Preservation
```

ProofWitness information must never enter RDGA.

```text
ProofWitnesses

∉

RDGA
```

---

# Construction Contract

RDC-1 guarantees that every valid:

```text
RelationalSkeleton
```

is transformed into an RDGA artifact sufficient to support:

```text
SID

PED

Q

Γ

MFE

RME

AUT
```

projection without consulting the original Lean source.

---

# Canonical Pipeline

```text
Lean Artifact
      ↓
   RSE-1
      ↓
   RSE-2.1
      ↓
    RDC-1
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
RDC-1

Purpose:
  RDGA Construction Backend

Input:
  RSE-2.1 RelationalSkeleton

Output:
  RDGA Artifact

Role:
  Construction Layer Between
  Relational Skeletons
  and RDGA

Status:
  Draft Specification

Readiness:
  Candidate For Prototype Backend
```
