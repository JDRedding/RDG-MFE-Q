# PORTABILITY_IR.md

# RDGMFEQ Portability IR

## Purpose

The SID/PED Portability IR is the canonical intermediate representation of the RDGMFEQ architecture.

It exists to permit faithful transpilation between otherwise unrelated representations while preserving relational structure.

```text
Artifact
    ↓

Representations

    ↓

SID/PED Portability IR

    ↓

Target Runtimes
```

The portability IR is not a runtime.

The portability IR is not a representation.

The portability IR is the transport layer connecting representations and runtimes.

---

# Relation to Existing Compiler Systems

The RDGMFEQ portability layer is conceptually closer to MLIR than to conventional LLVM IR.

```text
Equation
Stack
Hamiltonian
Graph
Narrative
```

behave similarly to MLIR dialects.

```text
SID/PED
```

acts as a common relational portability IR.

```text
Γ
```

performs transport and lowering.

```text
Q
```

performs validation and residual management.

Target runtimes provide alternative execution environments.

---

# Why a Portability IR Exists

Different representations expose different information.

```text
Equation
    exposes constraints

Graph
    exposes connectivity

Stack
    exposes symmetry

Hamiltonian
    exposes conservation

Narrative
    exposes causal sequence
```

The portability IR permits comparison between them.

---

# SID Layer

SID captures geometry.

```text
SID(G)

S
    Structure

I
    Interaction

D
    Dynamics
```

with:

```text
S ⊆ I ⊆ D
```

Purpose:

```text
What exists?

What relates?

What changes?
```

---

# PED Layer

PED captures function.

```text
PED(X)

P
    Power

E
    Evaluation

D
    Dynamics
```

Purpose:

```text
What is available?

What is admissible?

What is realized?
```

---

# Portability Boundary

Above the portability boundary:

```text
Equation

Graph

Narrative

Hamiltonian

Stack
```

Below the portability boundary:

```text
Hamiltonian Runtime

Stack Runtime

Clifford Runtime

RDGMFEQ Runtime
```

SID/PED remains constant.

---

# Canonical Bytecode Model

Conceptually:

```text
S_NEW

I_LINK

P_ALLOC

E_TEST

D_REALIZE

Q_CHECK
```

are the primitive instructions of the portability layer.

Example:

```text
S_NEW(E_i)

I_LINK(E_i,Aut(E_i))

P_ALLOC((p−1)/24)

E_TEST(1/|Aut(E_i)|)

D_REALIZE(sum)
```

---

# Γ Transport

Γ handles representation transport.

```text
Γ.TRANSPLE()

Γ.UPDATE()

Γ.LOWER()

Γ.RAISE()
```

Γ moves artifacts into and out of the portability layer.

---

# Q Validation

Q exists outside the portability IR.

```text
SID/PED
      ↓

Q Validation
```

Q decides:

```text
ADMIT

REJECT

PROJECT

REDUCE

RETURN
```

The portability IR itself remains runtime-independent.

---

# Round-Trip Principle

A successful transpilation satisfies:

```text
Artifact
    ↓
SID/PED
    ↓
Runtime

    ↓

SID/PED
    ↓
Artifact'
```

where:

```text
Artifact' ≈ Artifact
```

up to admissible representational change.

---

# Design Goal

```text
One Artifact
      ↓
Many Representations
      ↓
One Portable IR
      ↓
Many Runtimes
```

The portability IR exists to preserve relational meaning while permitting multiple representations and multiple runtime realizations.
