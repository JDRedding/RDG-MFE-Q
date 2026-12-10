# SPC-1.1: SID Projection Construction

## Abstract

SPC-1.1 defines the formal projection from a completed RDGA artifact into the SID representation.

This specification is the first projection layer in the RDG stack and marks the transition between:

```text
RDGA Algebra
```

and

```text
RDG Ontological Representation
```

SPC-1.1 does not alter RDGA content.

Instead, it reorganizes RDGA structures into the triadic SID representation:

```text
SID = (S,I,D)
```

where:

```text
S = Structure

I = Interaction

D = Dynamics
```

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
   SPC-1.1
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

# Purpose

The objective of SPC-1.1 is to construct:

```text
SID
=
(
 S,
 I,
 D
)
```

from an RDGA artifact while preserving:

```text
Object Structure

Relation Structure

Dependency Structure

Closure Structure
```

No information loss is permitted.

---

# Foundational Principle

SID is not identical to RDGA.

RDGA provides:

```text
Algebraic Representation
```

while SID provides:

```text
Ontological Organization
```

Thus:

```text
SID ≠ RDGA
```

and:

```text
SID ≠ Serialized Graph
```

The SID representation is a projection of RDGA content.

---

# Input Contract

Input:

```text
RDGA
(
 RDGAObjects,
 RDGARelations,
 RDGAMappings,
 RDGAConstraints,
 RDGADependencies,
 RDGAClosures
)
```

Required invariant:

```text
ProofWitnesses ∉ RDGA
```

Therefore:

```text
ProofWitnesses ∉ SID
```

---

# Output Contract

Output:

```text
SID
=
(
 S,
 I,
 D
)
```

where:

```text
S = Structure Layer

I = Interaction Layer

D = Dynamics Layer
```

---

# Core SID Variables

```text
S = Structural Objects

I = Interactions

D = Dynamics

O = RDGAObjects

R = RDGARelations

M = RDGAMappings

Dep = RDGADependencies

Cls = RDGAClosures
```

---

# Rule SPC-1.1

## Structure Projection

Input:

```text
RDGAObject
```

Projection:

```text
RDGAObject(X)
  ⇒
S(X)
```

Interpretation:

```text
Structural Loci

State Spaces

Object Domains

Product Objects
```

---

## Product Objects

Input:

```text
RDGAObject
(
 kind = Product
)
```

Projection:

```text
S(A×B)
```

Retain:

```text
KroneckerCandidate(A,B)
```

annotation.

---

# Rule SPC-1.2

## Relation Projection

Input:

```text
RDGARelation(R)
```

Projection:

```text
I(R)
```

Interpretation:

```text
Structural Interaction

Relational Coupling

Predicate Interaction
```

---

# Rule SPC-1.3

## Mapping Projection

Input:

```text
RDGAMapping(f)
```

Projection:

```text
I(f)
```

Interpretation:

```text
Directed Interaction

Channel

Functional Coupling
```

All mapping properties remain attached:

```text
Declared*

Verified*
```

---

# Rule SPC-1.4

## Dependency Projection

Input:

```text
RDGADependency(X,Y)
```

Projection:

```text
I(X → Y)
```

Interpretation:

```text
Structural Reliance

Construction Coupling

Dependency Interaction
```

Direction is preserved:

```text
tail = dependent

head = dependency
```

and must remain invariant.

---

# Rule SPC-1.5

## Closure Projection

Input:

```text
RDGAClosure
```

Projection:

```text
D(Closure)
```

Interpretation:

```text
Recursion

Fixed Point Potential

Self-Reference

Closure Structure
```

---

# Rule SPC-1.6

## ClosureGraph Projection

Input:

```text
RDGAClosureGraph
```

Projection:

```text
D(Graph)
```

Interpretation:

```text
Recursive Systems

Mutual Closures

Dependency Cycles

Composition Graphs
```

---

# Rule SPC-1.7

## Composition Projection

Input:

```math
R · S
```

Projection:

```text
D(R·S)
```

Interpretation:

```text
Dynamic Propagation

Flow Path

Transition Chain
```

Compositions enter D because they encode transformation pathways.

---

# Rule SPC-1.8

## Kronecker Projection

Input:

```math
R \otimes S
```

Projection:

```text
I(R⊗S)
```

with dynamic support:

```text
D(R⊗S)
```

Interpretation:

```text
Composite Coupling

Parallel Interaction

Product Dynamics
```

---

# Rule SPC-1.9

## Fork Projection

Input:

```math
R \pitchfork S
```

Projection:

```text
I(R⋔S)
```

with:

```text
D(R⋔S)
```

Interpretation:

```text
Branching Dynamics

Shared-Origin Interaction
```

---

# Rule SPC-1.10

## Join Projection

Input:

```math
R \curlyvee S
```

Projection:

```text
I(R⋎S)
```

with:

```text
D(R⋎S)
```

Interpretation:

```text
Convergent Dynamics

Shared-Destination Interaction
```

---

# Structure Layer Definition

Construct:

```text
S
=
{
 RDGAObjects
}
```

Equivalent form:

```text
S = O
```

---

# Interaction Layer Definition

Construct:

```text
I
=
{
 RDGARelations,
 RDGAMappings,
 RDGADependencies
}
```

Equivalent form:

```text
I
=
R ∪ M ∪ Dep
```

---

# Dynamics Layer Definition

Construct:

```text
D
=
{
 RDGAClosures,

 RDGAClosureGraph,

 Compositions,

 Kronecker Dynamics,

 Fork Dynamics,

 Join Dynamics
}
```

Equivalent form:

```text
D
=
Cls
∪
Comp
∪
Dyn
```

---

# Projection Determinism

The projection must behave as a pure function.

Requirement:

```text
SPC-DET-01
```

For identical RDGA input:

```text
SPC(RDGA₁)
=
SPC(RDGA₂)
```

whenever:

```text
RDGA₁
=
RDGA₂
```

No heuristic or probabilistic projection behavior is permitted.

---

# Projection Preservation

The following invariants must hold:

```text
Object Preservation

Relation Preservation

Mapping Preservation

Dependency Preservation

Closure Preservation
```

No RDGA structure may be discarded.

---

# SID Representation Warning

The SID artifact produced by SPC-1.1 is:

```text
SID Representation
```

not:

```text
SID Ontology Itself
```

SPC-1.1 specifies only the projection mechanism.

Ontological interpretation remains a higher-level RDG concern.

---

# Formal Projection Function

```text
F_sid
:
RDGA
→
SID
```

defined by:

```text
F_sid(RDGA)

=
(
 S,
 I,
 D
)
```

where:

```text
S = RDGAObjects

I =
 RDGARelations
 ∪
 RDGAMappings
 ∪
 RDGADependencies

D =
 RDGAClosures
 ∪
 RDGAClosureGraph
 ∪
 Compositions
 ∪
 Kronecker Dynamics
 ∪
 Fork Dynamics
 ∪
 Join Dynamics
```

---

# Output Guarantee

The output of SPC-1.1 shall be sufficient to support:

```text
PED Projection

Q Projection

Γ Projection

MFE Projection

RME Projection

AUT Projection
```

without consulting:

```text
Lean Source

RSE Artifacts

RDC Artifacts
```

again.

---

# Status

```text
SPC-1.1

Purpose:
  SID Projection Construction

Input:
  RDGA Artifact

Output:
  SID Representation

Projection:
  F_sid : RDGA → SID

Role:
  First Ontological Projection Layer

Readiness:
  Draft Specification
```
