# One Artifact, Many Runtimes

## Purpose

The central claim of the RDGMFEQ runtime architecture is:

```text
The artifact is primary.

The runtime is secondary.
```

An artifact may be realized through multiple runtimes without ceasing to be the same artifact.

The goal of the portability layer is to permit faithful transpilation between representations while preserving the underlying relational content.

# Core Principle

```text
The artifact is not the runtime.

The runtime is not the representation.

The representation is not the portability IR.

The portability IR is not the validator.

Each layer has a distinct responsibility.
```

RDGMFEQ therefore adopts:

```text
One Artifact
      ↓
Many Representations
      ↓
One Portable IR
      ↓
Many Runtimes
```

as its fundamental architecture.

---

# General Principle

```text
One Artifact
      ↓
Many Representations
      ↓
One Portable IR
      ↓
Many Runtimes
```

More explicitly:

```text
Artifact
      ↓

Equation
Graph
Stack
Hamiltonian
Lagrangian
Clifford
Narrative

      ↓

SID/PED Portability IR

      ↓

Hamiltonian Runtime

Lagrangian Runtime

Clifford Runtime

Stack Runtime

RDGMFEQ Runtime
```

The artifact remains invariant.

The realization changes.

---

# Why Multiple Runtimes Exist

Different runtimes expose different properties.

```text
Hamiltonian Runtime
    exposes conservation.

Lagrangian Runtime
    exposes action.

Clifford Runtime
    exposes geometry.

Stack Runtime
    exposes symmetry.

RDGMFEQ Runtime
    exposes realization,
    residuals,
    admissibility,
    and return paths.
```

No single runtime exposes everything.

---

# Runtime Independence

A runtime is not a theory.

A runtime is an execution environment.

The same SID/PED bytecode may execute on:

```text
Runtime A
Runtime B
Runtime C
```

while preserving the same artifact.

Conceptually:

```text
LLVM IR
      ↓

x86
ARM
RISCV
```

is analogous to:

```text
SID/PED
      ↓

Hamiltonian
Stack
Clifford
```

The execution environment changes.

The portability IR remains stable.

---

# Canonical Example

Artifact:

```text
Σ 1/|Aut(E)| = (p−1)/24
```

---

## Representation Layer

The artifact may appear as:

```text
Stack Formula

Weighted Vertex Diagram

Orbifold Count

Relational Graph

Narrative Description
```

---

## SID/PED Portability IR

Disassembly:

```text
[S]

Objects:
    E_i
    Aut(E_i)

[I]

Relation:
    E_i ↔ Aut(E_i)

[D]

Constraint:
    Σ weight_i = (p−1)/24

[P]

Capacity:
    (p−1)/24

[E]

Weight:
    1/|Aut(E_i)|

[D]

Realization:
    Weighted accumulation
```

---

# Runtime Realizations

## Stack Runtime

Interpretation:

```text
Weighted orbifold count.
```

Question answered:

```text
Why does the weight exist?
```

Answer:

```text
Symmetry.
```

---

## Hamiltonian Runtime

Interpretation:

```text
Conserved quantity distributed
among admissible states.
```

Question answered:

```text
What is conserved?
```

Answer:

```text
Total mass.
```

---

## Lagrangian Runtime

Interpretation:

```text
Weighted contribution to an
action-constrained realization.
```

Question answered:

```text
Which realizations satisfy
the global constraint?
```

---

## Clifford Runtime

Interpretation:

```text
Geometric symmetry classes and
equivalence structures.
```

Question answered:

```text
What geometric structure
is preserved?
```

---

## RDGMFEQ Runtime

Interpretation:

```text
Capacity
    ↓
Evaluation
    ↓
Realization
    ↓
Closure
    ↓
Residual Analysis
    ↓
Q Return
```

Question answered:

```text
How is capacity realized?

What remains unresolved?

What returns?
```

---

# Runtime Comparison

| Runtime | Primary Exposure |
|----------|----------|
| Hamiltonian | Conservation |
| Lagrangian | Action |
| Clifford | Geometry |
| Stack | Symmetry |
| RDGMFEQ | Realization + Residual |

None is privileged.

Each runtime reveals information unavailable or obscured in another.

---

# Round-Trip Principle

A valid transpilation permits reconstruction.

```text
Artifact
    ↓

SID/PED

    ↓

Runtime

    ↓

Disassembly

    ↓

SID/PED

    ↓

Artifact'
```

Requirement:

```text
Artifact' ≈ Artifact
```

up to admissible representation changes.

---

# Mathematical Archaeology

The disassembler enables recovery of artifacts from runtime realizations.

Examples:

```text
Hamiltonian
      ↓
SID/PED

Stack
      ↓
SID/PED

Narrative
      ↓
SID/PED

Graph
      ↓
SID/PED
```

The objective is to recover the relational structure that survives representation changes.

---

# Runtime Selection

Select a runtime according to the property of interest.

```text
Conservation
    → Hamiltonian

Action
    → Lagrangian

Geometry
    → Clifford

Symmetry
    → Stack

Admissibility
Residuals
Return Paths
    → RDGMFEQ
```
