# RDG-MFE-Q Documentation

## Start Here

RDG-MFE-Q begins with two foundational concepts: **Relationalism** and **Dynamism**.

1. [What is Relationalism?](./What%20is%20Relationalism%3F.md)
2. [What is Dynamism?](./What%20is%20Dynamism%3F.md)

**Relationalism** introduces distinctions, relations, dynamics, invariants, and emergent geometry. It explains how relational structure is identified and how models arise as projections of that structure.

**Dynamism** examines how relations remain active, maintain stability, respond to asymmetry, and transition between stable regimes. It demonstrates why stability does not require stillness and why geometry alone cannot fully describe an evolving system.

Together, these papers introduce the fundamental progression:

Distinction → Relation → Dynamics → Invariant → Geometry → Projection → Model

**Geometry is derived. Dynamics is fundamental. Closure does not necessarily terminate dynamics.**

New readers should begin with Relationalism, continue with Dynamism, and then explore the technical RDG, MFE, Q, and compiler documentation.

> **Local closure. Open horizon. Welcome to reality.**

---

## Framework Layers

The RDG-MFE-Q framework is a research program centered on relational structure, dynamic processes, admissibility, portability, and reconstruction. Relationalism and Dynamism establish the foundations. Relational Dynamic Geometry Algebra (RDGA) makes them constructive through relational generators, algebraic representations, dynamic updates, and clipping residuals governed by Q admissibility. See [Relational Mathematics](https://github.com/JDRedding/RDG-MFE-Q/blob/main/docs/rdg/Relational%20Dynamic%20Geometry%20Algebra%20(RDGA).md).

At a high level, the framework is organized around four major layers:

```text
RDG
  Relational Structure

MFE
  Dynamic Processes and Flux

Q
  Admissibility and Moderation

Runtime
  Portability, Execution, and Reconstruction
```

The repository documentation is organized around these layers together with supporting operator references, mathematical archaeology, and implementation-oriented compiler/runtime specifications.

---

# Documentation Structure

```text
docs/

├── rdg/
│   Relational Dynamic Geometry
│
├── mfe/
│   Momentum Flux Engine
│
├── q/
│   Admissibility, Moderation, and Residuals
│
├── operators/
│   Core Operator Reference
│
├── runtime/
│   Runtime, Portability, and Compiler Architecture
│
├── lean/
│   Lean → RDGA Compilation Pipeline
│
├── Mathematical Archaeology
│   Mathematical Archaeology Notes
│
├── img/
│   Diagrams and Visual References
│
└── legacy/
    Historical and Superseded Material
```

---

# Framework Overview

The framework may be viewed as three connected systems:

```text
Knowledge System
```

```text
Artifacts
     ↓
Representations
     ↓
Relational Structure
```

```text
Projection System
```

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

```text
Runtime System
```

```text
Artifact
  ↓
Portable IR
  ↓
Runtime
  ↓
Reconstruction
```

---

# Major Documentation Areas

## RDG

Location:

```text
docs/rdg/
```

Contains documentation related to:

```text
Relational Dynamic Geometry

Structure

Interaction

Dynamics

Projection

Relational Construction
```

RDG provides the geometric and relational foundation of the framework.

---

## MFE

Location:

```text
docs/mfe/
```

Contains documentation related to:

```text
Momentum Flux Engine

Dynamics

Flow

Transitions

Stability
```

MFE provides the dynamic layer operating on relational structures.

---

## Q

Location:

```text
docs/q/
```

Contains documentation related to:

```text
Admissibility

Moderation

Constraint Evaluation

Residual Management

Projection Control
```

Q governs admissibility throughout the framework.

---

## Operators

Location:

```text
docs/operators/
```

Contains:

```text
Operator Definitions

Operator Sheets

Reference Material

Relational Algebra Components
```

This is the primary operator reference section.

---

# Mathematical Archaeology

Location:

```text
docs/Mathematical Archaeology
```

Mathematical Archaeology investigates how mathematical structures may be extracted, compared, decomposed, transformed, and reconstructed from artifacts.

Typical workflow:

```text
Artifact
   ↓
Extraction
   ↓
Relations
   ↓
Translation
   ↓
RDG Models
```

This section provides supporting methodologies for extracting structure from mathematics, formal systems, diagrams, symbolic systems, and other artifacts.

---

# Lean → RDGA Pipeline

Location:

```text
docs/lean/
```

This section documents the formal Lean-to-RDGA pipeline.

Current specification set:

```text
RSE-1
  Relational Skeleton Extraction

RSE-2.1
  Relational Skeleton AST

RDC-1.2
  RDGA Construction Rules

SPC-1.1
  SID Projection Construction
```

Pipeline:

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

Design principles:

```text
Structure and proof are separated.

Proof witnesses are metadata.

RDGA artifacts are self-contained.

Transformations are deterministic.

Projection stages are pure functions.
```

---

# Runtime Architecture

Location:

```text
docs/runtime/
```

The runtime subsystem defines a portable execution architecture.

Primary principle:

```text
One Artifact
      ↓
Many Representations
      ↓
One Portable IR
      ↓
Many Runtimes
```

Runtime flow:

```text
Artifact
    ↓

Representations

    ↓

SID/PED Portability IR

    ↓

Γ Transport

    ↓

Q Validation

    ↓

Target Runtime

    ↓

Disassembly
```

---

## Runtime Layer Stack

```text
Artifact Object Model
        ↓

Portability IR
        ↓

Bytecode
        ↓

Runtime API
        ↓

Validation
        ↓

Runtime Realization
        ↓

Disassembly
```

---

## Runtime Documentation

### Architecture

```text
runtime/README.md

runtime/ONE_ARTIFACT_MANY_RUNTIMES.md
```

### Core Runtime Specifications

```text
runtime/ARTIFACT_OBJECT_MODEL.md

runtime/PORTABILITY_IR.md

runtime/BYTECODE_SPEC.md

runtime/SHARED_RUNTIME_API.md

runtime/Q_VALIDATION_LAYER.md
```

### Runtime Realization

```text
runtime/TARGET_RUNTIMES.md
```

### Compiler Architecture

```text
runtime/MLIR_DIALECT_ARCHITECTURE.md

runtime/LLVM_BACKEND_ARCHITECTURE.md
```

### Inspection and Recovery

```text
runtime/SID/SID_PED_DISASSEMBLER.md

runtime/SID/SID_PED_Disassembler_Extension.md
```

---

# Compiler Architecture

The repository increasingly adopts a compiler-style organization.

Conceptually:

```text
Artifact
     ↓

Extraction
     ↓

Intermediate Representation
     ↓

Construction
     ↓

Projection
     ↓

Portability IR
     ↓

Bytecode
     ↓

Runtime
     ↓

Disassembly
     ↓

Reconstruction
```

This architecture supports:

```text
Transpilation

Validation

Execution

Inspection

Recovery
```

while preserving portability across runtime environments.

---

# Design Principles

## Artifact First

```text
The artifact is primary.

Representations are secondary.
```

The goal is preservation of relational content across transformations.

---

## Portability First

```text
One Artifact

Many Representations

One Portable IR

Many Runtimes
```

Artifacts should not depend upon a single runtime implementation.

---

## Admissibility First

```text
Q determines admissibility.
```

Validity, moderation, and acceptance are handled through Q-based projection and validation layers.

---

## Reconstruction First

```text
Disassembly enables recovery.
```

Artifacts should support inspection and reconstruction after execution or transformation.

---

## Round-Trip Design

The long-term objective is:

```text
Artifact
    ⇄
Representation
    ⇄
Portable IR
    ⇄
Runtime
```

with sufficient information preserved to permit reconstruction and analysis.

---

# Current Status

## Stable Documentation Areas

```text
RDG

MFE

Q

Operators

Runtime Architecture
```

## Active Development Areas

```text
Lean → RDGA Specifications

Runtime Specifications

Projection Specifications

Compiler Architecture
```

## Future Work

```text
PED Projection Construction

Q Projection Construction

Γ Projection Construction

MFE Projection Construction

RME Projection Construction

AUT Projection Construction

Reference Implementations

Conformance Test Suites
```

---

# Intended Audience

This repository is intended for readers interested in:

```text
Relational Systems

Knowledge Representation

Formal Methods

Compiler Architecture

Runtime Design

Mathematical Archaeology

Experimental Mathematical Frameworks

Executable Relational Models
```

The repository contains both conceptual and implementation-oriented documentation supporting the ongoing development of the RDG-MFE-Q framework.
