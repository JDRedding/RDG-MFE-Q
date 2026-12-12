# RDG-MFE-Q

## Start Here

- [What is Relationalism?](https://github.com/JDRedding/RDG-MFE-Q/blob/main/docs/What%20is%20Relationalism%3F.md)
- [What is Dynamism?](https://github.com/JDRedding/RDG-MFE-Q/blob/main/docs/What%20is%20Dynamism%3F.md)

Relationalism and dynamism are the philosophical foundation of RDG-MFE-Q.

They introduces the core ideas of distinction, relation, dynamics, invariants, geometry, and projection, and explains the relational chain from which the RDG-MFE-Q framework is constructed.

New readers should begin here before continuing to the more technical components of the framework.

## Overview

RDG-MFE-Q is a research framework organized around relational structure, dynamic processes, admissibility, portability, and reconstruction.

At its core, the framework explores the idea that:

```text
Relations generate structure.

Structure supports dynamics.

Dynamics produce evolution.

Admissibility constrains evolution.

Representations remain portable.

Artifacts remain recoverable.
```

The repository contains conceptual models, operator definitions, runtime architecture, mathematical archaeology workflows, compiler-style specifications, reference implementations, diagrams, and experimental code.

---

# Conceptual Stack

The framework is organized into several interconnected layers.

```text
RDG
   Relational Dynamic Geometry

MFE
   Momentum Flux Engine

Q
   Admissibility and Moderation

RDGA
   Relational Dynamic Geometry Algebra

SID/PED
   Portability and Representation Layer

Runtime
   Execution and Reconstruction
```

Together these components provide a path from relational description to executable realization.

---

# Repository Structure

```text
RDG-MFE-Q/

├── _Paper/
│   Papers, manuscripts, and primary theory documents
│
├── _rdg/
│   Relational Dynamic Geometry models
│
├── _mfe/
│   Momentum Flux Engine models
│
├── _q/
│   Q-system and admissibility models
│
├── _uml/
│   UML diagrams and architectural models
│
├── _src/
│   Experimental source code
│
├── _tests/
│   Test and validation materials
│
├── _scripts/
│   Utility and support scripts
│
├── code/
│   Executable and prototype implementations
│
├── docs/
│   Active documentation and specifications
│
└── LICENSE
```

---

# Documentation

The primary documentation now resides under:

```text
docs/
```

This documentation increasingly serves as the canonical specification set for the framework.

---

## Documentation Areas

### RDG

```text
docs/rdg/
```

Topics:

```text
Relational Geometry

Structure

Interaction

Dynamics

Projection
```

---

### MFE

```text
docs/mfe/
```

Topics:

```text
Momentum Flux

Dynamic Processes

Transitions

Stability
```

---

### Q

```text
docs/q/
```

Topics:

```text
Admissibility

Moderation

Constraint Systems

Residual Management
```

---

### Operators

```text
docs/operators/
```

Topics:

```text
Operator Reference

Relational Algebra

Transformation Rules
```

---

### Runtime

```text
docs/runtime/
```

Topics:

```text
Portable IR

Execution

Validation

Compilation

Disassembly

Reconstruction
```

---

### Lean → RDGA

```text
docs/lean/
```

Topics:

```text
Relational Skeleton Extraction

RDGA Construction

SID Projection

Compiler Architecture

Conformance Testing
```

Current specification series:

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

---

### Mathematical Archaeology

```text
docs/Mathematical Archaeology
```

Topics:

```text
Artifact Analysis

Pattern Recovery

Formal Translation

Structure Extraction

Comparative Mathematics
```

---

# Runtime Architecture

The framework may be viewed as a portable artifact execution system.

Core principle:

```text
One Artifact
      ↓
Many Representations
      ↓
One Portable IR
      ↓
Many Runtimes
```

---

## Runtime Pipeline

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

    ↓

Reconstruction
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

# Compiler Architecture

The repository increasingly adopts a compiler-style architecture.

```text
Artifact
      ↓

Extraction
      ↓

Relational Skeleton
      ↓

RDGA
      ↓

SID/PED
      ↓

Portable IR
      ↓

Bytecode
      ↓

Runtime
      ↓

Reconstruction
```

This architecture supports:

```text
Analysis

Transformation

Validation

Execution

Inspection

Recovery
```

while preserving fidelity across representations.

---

# Design Principles

## Artifact First

```text
The artifact is primary.

Representations are secondary.
```

The goal is preservation of relational content rather than attachment to any specific representation.

---

## Structure Before Execution

```text
Extract

Represent

Validate

Execute
```

Execution is downstream from representation.

---

## Admissibility Before Realization

```text
Q determines admissibility.
```

Not every structure is necessarily realizable.

Admissibility governs what may progress through the pipeline.

---

## Portability Before Runtime

```text
One Artifact

Many Runtimes
```

Representations should remain portable across execution environments.

---

## Reconstruction Matters

```text
Disassembly enables recovery.
```

Artifacts should remain inspectable and reconstructable after transformation or execution.

---

# Development Status

Current repository contents include:

```text
Core Framework Documentation

RDG Documentation

MFE Documentation

Q Documentation

Operator Specifications

Runtime Specifications

Compiler Specifications

Lean → RDGA Architecture

Mathematical Archaeology Notes

Prototype Code

UML Models
```

The specifications are substantially ahead of implementation and are intended to guide future development and validation efforts.

---

# Current Research Directions

Major active areas include:

```text
Lean → RDGA Compilation

Relational Skeleton Extraction

SID/PED Portability Layers

Runtime Architecture

Compiler Infrastructure

Mathematical Archaeology

Relational Dynamic Geometry

Momentum Flux Models

Admissibility Systems
```

---

# Intended Audience

This repository is intended for readers interested in:

```text
Formal Methods

Knowledge Representation

Compiler Design

Relational Systems

Mathematical Archaeology

Runtime Architecture

Experimental Mathematical Frameworks

Executable Relational Models
```

The project combines theoretical exploration with implementation-oriented specifications and prototype infrastructure aimed at building portable, reconstructable relational artifacts.
