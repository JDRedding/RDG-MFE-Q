# Lean → RDGA Documentation

This directory contains the formal specification series for transforming Lean 4 artifacts into Relational Dynamic Geometry Algebra (RDGA) artifacts and projecting them into the RDG framework.

The documents in this folder define a compiler-style pipeline:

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

The objective is to treat Lean artifacts as relational specifications, extract their structural content, construct a self-contained RDGA representation, and then project that representation through the RDG mode stack.

---

# Overview

The specification is divided into four major layers.

## Extraction Layer

Responsible for identifying and extracting relational structure from Lean artifacts.

### RSE-1

**Relational Skeleton Extraction for Lean 4 Artifacts**

Defines:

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

Purpose:

```text
Lean → Relational Skeleton
```

---

## Intermediate Representation Layer

Responsible for storing extracted structure in a canonical implementation-neutral form.

### RSE-2.1

**Relational Skeleton AST Specification**

Defines:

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

Purpose:

```text
Relational Skeleton
        ↓
Canonical AST
```

This specification serves as the primary intermediate representation (IR) between extraction and algebra construction.

---

## Algebra Construction Layer

Responsible for constructing RDGA artifacts.

### RDC-1.2

**RDGA Construction Rules**

Defines the mapping:

```text
RelationalSkeleton
        ↓
RDGA
```

Core primitive RDGA types:

```text
RDGAObject

RDGARelation

RDGAMapping

RDGAConstraint

RDGADependency

RDGAClosure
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

Key invariant:

```text
ProofWitnesses ∉ RDGA
```

The output RDGA artifact must be self-contained and support all downstream projections without consulting the original Lean source.

---

## Projection Layer

Responsible for projecting RDGA artifacts into the RDG mode stack.

### SPC-1.1

**SID Projection Construction**

Defines:

```text
F_sid
:
RDGA → SID
```

where:

```text
SID
=
(
 S,
 I,
 D
)
```

and:

```text
S = Structure

I = Interaction

D = Dynamics
```

Projection rules:

```text
RDGAObject
      ↓
      S

RDGARelation
RDGAMapping
RDGADependency
      ↓
      I

RDGAClosure
RDGAClosureGraph
Composition
      ↓
      D
```

Important:

```text
SID Representation
≠
SID Ontology
```

SPC-1.1 specifies only the projection mechanism.

---

# Design Principles

The Lean → RDGA specifications are built around the following principles.

## 1. Separation of Structure and Proof

Proof tactics are not structural entities.

Examples:

```text
simp

omega

rw

linarith

aesop

cases
```

remain:

```text
ProofWitness
```

metadata only.

They never become:

```text
RDGAObject

RDGARelation

RDGAMapping

RDGADependency

RDGAClosure
```

---

## 2. Algebra Before Ontology

The workflow explicitly separates:

```text
RDGA Algebra
```

from:

```text
RDG Ontology
```

Construction occurs first:

```text
Lean
 ↓
RDGA
```

Projection occurs later:

```text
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

## 3. Self-Contained Artifacts

After RDC-1.2:

```text
Lean Source
```

is no longer required.

All downstream stages operate exclusively on:

```text
RDGA
```

artifacts.

---

## 4. Deterministic Transformations

Every stage is defined as a pure function.

```text
Same Input
    ↓
Same Output
```

No projection stage may rely on hidden state, external context, or heuristic interpretation.

---

# Current Status

| Specification | Purpose | Status |
|--------------|---------|---------|
| RSE-1 | Relational Skeleton Extraction | Draft Stable |
| RSE-2.1 | Relational Skeleton AST | Prototype Ready |
| RDC-1.2 | RDGA Construction Rules | Prototype Ready |
| SPC-1.1 | SID Projection Construction | Draft |
| PED Projection | Planned | Future Work |
| Q Projection | Planned | Future Work |
| Γ Projection | Planned | Future Work |
| MFE Projection | Planned | Future Work |
| RME Projection | Planned | Future Work |
| AUT Projection | Planned | Future Work |

---

# Repository Roadmap

Completed:

```text
RSE-1

RSE-2.1

RDC-1.2

SPC-1.1
```

Planned:

```text
SPC-1.2
PED Projection Construction

SPC-1.3
Q Projection Construction

SPC-1.4
Γ Projection Construction

SPC-1.5
MFE Projection Construction

SPC-1.6
RME Projection Construction

SPC-1.7
AUT Projection Construction
```

---

# Document Dependency Graph

```text
RSE-1
  ↓
RSE-2.1
  ↓
RDC-1.2
  ↓
SPC-1.1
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

# Intended Audience

This documentation is intended for:

```text
Lean Metaprogramming Developers

Compiler Authors

Formal Methods Researchers

Knowledge Representation Researchers

Mathematical Archaeology Practitioners

RDG / RDGA Contributors
```

The specifications are written to support both implementation and theoretical development of the Lean → RDGA → RDG toolchain.
