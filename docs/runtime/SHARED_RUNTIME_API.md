# RDGMFEQ Shared Runtime API

## Purpose

The Shared Runtime API defines the minimum interface implemented by all RDGMFEQ runtimes.

Examples:

```text
Hamiltonian Runtime

Lagrangian Runtime

Clifford Runtime

Stack Runtime

RDGMFEQ Runtime
```

Although runtimes realize SID/PED differently, they must expose the same logical operations.

---

# Runtime Architecture

```text
Artifact
    ↓

Representations

    ↓

SID/PED IR

    ↓

Γ Transport

    ↓

Q Validation

    ↓

Target Runtime
```

The Shared Runtime API begins at the SID/PED layer.

---

# Runtime Compliance

A runtime is compliant if it implements:

```text
SID Operations

PED Operations

Γ Services

Q Integration

Control Flow

Artifact Introspection
```

---

# SID API

## Structure

### S.NEW

```text
S.NEW(id)
```

Create structural object.

Input:

```text
Object Identifier
```

Output:

```text
Structure Object
```

---

### S.MERGE

```text
S.MERGE(a,b)
```

Merge equivalent structures.

---

### S.CLOSE

```text
S.CLOSE()
```

Compute structural closure.

---

## Interaction

### I.LINK

```text
I.LINK(a,b,type)
```

Create relation.

---

### I.UNLINK

```text
I.UNLINK(a,b)
```

Remove relation.

---

### I.PROP

```text
I.PROP()
```

Propagate interaction closure.

---

### I.CLOSE

```text
I.CLOSE()
```

Interaction closure.

---

## Dynamics

### D.STEP

```text
D.STEP(dt)
```

Advance dynamic state.

---

### D.REALIZE

```text
D.REALIZE(x)
```

Realize admissible state.

---

### D.CLOSE

```text
D.CLOSE()
```

Dynamic closure.

---

# PED API

## Power

### P.ALLOC

```text
P.ALLOC(target,value)
```

Assign capacity.

---

### P.RELEASE

```text
P.RELEASE(target)
```

Release capacity.

---

### P.TRANSFER

```text
P.TRANSFER(a,b,v)
```

Move capacity.

---

## Evaluation

### E.TEST

```text
E.TEST(x)
```

Evaluate admissibility.

---

### E.SCORE

```text
E.SCORE(x)
```

Assign evaluation metric.

---

### E.SELECT

```text
E.SELECT(set)
```

Select admissible subset.

---

# Γ Services

Γ provides representation transport.

---

### Γ.UPDATE

```text
Γ.UPDATE()
```

Recompute portable state.

---

### Γ.TRANSPLE

```text
Γ.TRANSPLE(target)
```

Faithful transpilation.

Examples:

```text
Equation
    → SID/PED

Stack
    → SID/PED

Hamiltonian
    → SID/PED
```

---

### Γ.LOWER

```text
Γ.LOWER(runtime)
```

Lower into runtime form.

---

### Γ.RAISE

```text
Γ.RAISE()
```

Recover portable form.

---

# Q Integration

Every runtime must delegate validation to Q.

Required operations:

```text
Q.CHECK

Q.ADMIT

Q.REJECT

Q.PROJECT

Q.REDUCE

Q.RETURN
```

The runtime may not bypass Q.

---

# Introspection API

The runtime must expose disassembly.

---

### DISASM

```text
DISASM(artifact)
```

Produces:

```text
SID Listing

PED Listing

Γ Dependencies

Q Dependencies

Control Flow Graph
```

---

### CFG

```text
CFG(artifact)
```

Returns:

```text
Control Flow Graph
```

---

# Control Flow API

Every runtime must support:

```text
JMP

JTRUE

JFALSE

CALL

RET

HALT
```

Control flow is runtime-neutral.

---

# Nested Artifact API

Artifacts may contain artifacts.

---

### ENTER

```text
ENTER(artifact)
```

Enter nested artifact.

---

### EXIT

```text
EXIT()
```

Leave nested artifact.

---

Example:

```text
Hamiltonian

    PDE

        Relational Graph
```

---

# Runtime Capability Query

Each runtime must expose:

### CAPS

```text
CAPS()
```

Returns:

```text
Supported Opcodes

Supported Types

Supported Lowerings

Supported Validation Modes
```

---

# Runtime Signature

A compliant runtime may be described as:

```text
Runtime {

    SID

    PED

    Γ

    Q

    CFG

    DISASM

}
```

---

# Minimal Runtime

The smallest legal runtime must implement:

```text
S.NEW

I.LINK

D.STEP

P.ALLOC

E.TEST

Γ.UPDATE

Q.CHECK

DISASM

HALT
```

All remaining functionality may be layered on top.

---

# Design Principle

The Shared Runtime API exists to ensure:

```text
One Artifact
      ↓
Many Representations
      ↓
One Portable IR
      ↓
Many Runtimes
```

without changing the underlying relational content.

A runtime may differ in realization.

It may not differ in API contract.
