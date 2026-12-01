# SID/PED_DISASSEMBLER

# RDGMFEQ SID/PED Disassembler
Role Within RDGMFEQ

```text
SID/PED
    = Portability IR

Γ
    = Transport Layer

Q
    = Validation Layer

Disassembler
    = Runtime Recovery Layer
```

The disassembler is the primary machinery for Mathematical Archaeology.

It recovers relational structure from artifacts, equations, runtimes, narratives, and geometric constructions by expressing them in a common SID/PED bytecode listing format.

## Purpose

The SID/PED Disassembler is the reverse-analysis component of the RDGMFEQ runtime architecture.

Its purpose is to recover portable relational bytecode from an artifact, representation, or runtime realization.

Conceptually:

```text
Artifact
    ↓
Transpiler
    ↓
SID/PED IR
    ↓
Runtime

      ↑

Disassembler
```

The disassembler performs the inverse operation of transpilation:

```text
Equation
      ↓
SID/PED Listing

Graph
      ↓
SID/PED Listing

Hamiltonian Runtime
      ↓
SID/PED Listing

Stack Runtime
      ↓
SID/PED Listing

Narrative
      ↓
SID/PED Listing
```

The goal is not symbolic equivalence.

The goal is recovery of the underlying relational structure, functional dynamics, admissibility constraints, and residual content.

---

# Design Goals

The disassembler should:

1. Recover SID structure.
2. Recover PED function.
3. Recover Γ transport dependencies.
4. Recover Q dependencies.
5. Identify unresolved residuals.
6. Produce a portable listing independent of runtime.

---

# Listing Format

A disassembly listing is divided into sections:

```text
HEADER

[S]
[I]
[D]

[P]
[E]
[D]

[Γ]

[Q]

[RESIDUAL]

[CLOSURE]
```

---

# Header

Contains artifact metadata.

Example:

```text
ARTIFACT:
    Eichler-Deuring Mass Formula

SOURCE_RUNTIME:
    Stack

IR_VERSION:
    RDGMFEQ-0.1
```

---

# SID Section

Structural decomposition.

## [S]

Objects and structural standing.

Example:

```text
[S]

OBJ:
    E_i

OBJ:
    Aut(E_i)

STRUCTURE:
    Supersingular Class
```

---

## [I]

Interactions.

Example:

```text
[I]

LINK:
    E_i → Aut(E_i)

TYPE:
    Symmetry Relation
```

---

## [D]

Dynamic closure.

Example:

```text
[D]

ACCUMULATE:
    Σ 1/|Aut(E_i)|

CONSTRAINT:
    = (p−1)/24
```

---

# PED Section

Functional decomposition.

## [P]

Capacity.

Example:

```text
[P]

ALLOC:
    (p−1)/24

TYPE:
    Total Capacity
```

---

## [E]

Evaluation.

Example:

```text
[E]

WEIGHT:
    1/|Aut(E_i)|

ROLE:
    Admissibility Factor
```

---

## [D]

Realization dynamics.

Example:

```text
[D]

REALIZE:
    Σ weights

MODE:
    Weighted Accumulation
```

---

# Γ Section

Representation transport.

Records how the artifact entered the IR.

Example:

```text
[Γ]

SOURCE:
    Stack Runtime

LOWERING:
    Orbifold Weight
        ↓
    Evaluation Factor

STATUS:
    Faithful
```

---

# Q Section

Admissibility dependencies.

Example:

```text
[Q]

CHECK:
    Closure

STATUS:
    Admissible

ACTION:
    Admit
```

---

# Residual Section

Unresolved content.

Example:

```text
[RESIDUAL]

COUNT:
    0

STATUS:
    None
```

or

```text
[RESIDUAL]

TYPE:
    Projection Loss

SOURCE:
    Runtime Lowering

ACTION:
    Return_Q
```

---

# Closure Section

Final closure report.

Example:

```text
[CLOSURE]

MATCH:
    TRUE

RECONSTRUCTABLE:
    TRUE

ROUNDTRIP:
    VERIFIED
```

---

# Bytecode Listing Grammar

Canonical form:

```text
OFFSET  OPCODE        OPERANDS
```

Example:

```text
0001    S_NEW         E_i
0002    S_NEW         Aut(E_i)

0003    I_LINK        E_i,Aut(E_i)

0004    P_ALLOC       (p−1)/24

0005    E_TEST        1/|Aut(E_i)|

0006    D_REALIZE     SUM

0007    Q_CHECK       Closure

0008    Q_ADMIT       State

0009    CLOSE         TRUE
```

---

# Runtime Recovery

The same artifact may produce different runtime-specific listings.

## Stack Runtime

```text
S_NEW       StackObject

I_LINK      Morphism

E_TEST      AutomorphismWeight

D_REALIZE   StackMass
```

---

## Hamiltonian Runtime

```text
S_NEW       Coordinate

I_LINK      Coupling

P_ALLOC     Momentum

D_STEP      HamiltonFlow
```

---

## Clifford Runtime

```text
S_NEW       Multivector

I_LINK      GeometricProduct

D_STEP      RotorEvolution
```

---

# Round-Trip Criterion

A successful disassembly satisfies:

```text
Artifact
    ↓
SID/PED IR
    ↓
Runtime

      ↓

Disassemble

      ↓

SID/PED IR'

      ↓

Artifact'
```

With:

```text
Artifact' ≈ Artifact
```

up to admissible representational differences.

---

