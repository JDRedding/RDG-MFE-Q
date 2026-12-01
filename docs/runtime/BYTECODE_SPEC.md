# RDGMFEQ Bytecode Specification

## Purpose

The RDGMFEQ Bytecode Specification defines the canonical executable form
of the SID/PED Portability IR.

All compliant runtimes consume the same bytecode.

```text
Artifact
    ↓

Representations

    ↓

SID/PED Bytecode

    ↓

Q Validation

    ↓

Runtime
```

The bytecode is runtime-independent.

---

# Design Goals

The bytecode must:

```text
Represent SID geometry.

Represent PED dynamics.

Support Γ transport.

Integrate with Q validation.

Permit round-trip reconstruction.
```

---

# Execution Model

Execution proceeds as:

```text
Load

Structure

Interaction

Power

Evaluation

Dynamics

Validation

Closure
```

Every instruction operates on relational objects.

---

# Address Space

Instructions are addressed sequentially.

```text
0000

0001

0002
```

Example:

```text
0000 S_NEW     @A

0001 S_NEW     @B

0002 I_LINK    @A,@B
```

---

# Operand Types

## Structure Object

```text
@Object
```

Examples:

```text
@E_i

@Vertex

@Node
```

---

## Relation

```text
%Relation
```

Examples:

```text
%Dependency

%Coupling

%Symmetry

%Evaluation
```

---

## Capacity

```text
#Capacity
```

Examples:

```text
#Momentum

#Action

#(p−1)/24
```

---

## Evaluation

```text
?Evaluation
```

Examples:

```text
?Weight

?1/|Aut(E)|

?Score
```

---

## Residual

```text
!Residual
```

Examples:

```text
!ProjectionLoss

!ClosureResidual

!TransportResidual
```

---

# Opcode Groups

## Structure Opcodes

### S_NEW

```text
S_NEW @Object
```

Create structure.

---

### S_MERGE

```text
S_MERGE @A,@B
```

Merge equivalent structures.

---

### S_CLOSE

```text
S_CLOSE
```

Compute structural closure.

---

## Interaction Opcodes

### I_LINK

```text
I_LINK @A,@B,%Relation
```

Create relation.

---

### I_UNLINK

```text
I_UNLINK @A,@B
```

Remove relation.

---

### I_PROP

```text
I_PROP
```

Propagate interaction closure.

---

### I_CLOSE

```text
I_CLOSE
```

Interaction closure.

---

## PED Opcodes

### P_ALLOC

```text
P_ALLOC #Capacity
```

Allocate capacity.

---

### P_TRANSFER

```text
P_TRANSFER #Capacity,@A,@B
```

Transfer capacity.

---

### E_TEST

```text
E_TEST ?Evaluation
```

Evaluate admissibility.

---

### E_SCORE

```text
E_SCORE ?Evaluation
```

Compute evaluation metric.

---

### D_REALIZE

```text
D_REALIZE State
```

Realize admissible state.

---

### D_STEP

```text
D_STEP dt
```

Advance dynamics.

---

## Γ Opcodes

### GAMMA_UPDATE

```text
GAMMA_UPDATE
```

Recompute state.

---

### GAMMA_TRANSPLE

```text
GAMMA_TRANSPLE Target
```

Transpile representation.

---

### GAMMA_LOWER

```text
GAMMA_LOWER Runtime
```

Lower into runtime form.

---

### GAMMA_RAISE

```text
GAMMA_RAISE
```

Recover portability form.

---

## Q Opcodes

### Q_CHECK

```text
Q_CHECK
```

Run admissibility check.

---

### Q_ADMIT

```text
Q_ADMIT
```

Accept state.

---

### Q_PROJECT

```text
Q_PROJECT !Residual
```

Project toward admissibility.

---

### Q_REDUCE

```text
Q_REDUCE !Residual
```

Reduce residual.

---

### Q_RETURN

```text
Q_RETURN !Residual
```

Return residual to Q□.

---

# Control Flow

## Labels

```text
entry:

loop:

admit:

reject:

end:
```

---

## Branches

### JMP

```text
JMP label
```

Unconditional branch.

---

### JTRUE

```text
JTRUE condition,label
```

Branch on success.

---

### JFALSE

```text
JFALSE condition,label
```

Branch on failure.

---

## Calls

### CALL

```text
CALL artifact_id
```

Enter nested artifact.

---

### RET

```text
RET
```

Return to caller.

---

### HALT

```text
HALT
```

Terminate execution.

---

# Nested Artifact Frames

Artifacts may contain artifacts.

Example:

```text
Hamiltonian

    PDE

        Relational Graph
```

Frame structure:

```text
ENTER_ARTIFACT

...

EXIT_ARTIFACT
```

---

# Validation States

Every executed block ends in:

```text
VALID

PROJECTED

REDUCED

RETURNED

REJECTED
```

---

# Canonical Listing Format

```text
OFFSET  OPCODE      OPERANDS
```

Example:

```text
0000 S_NEW       @E_i

0001 S_NEW       @Aut(E_i)

0002 I_LINK      @E_i,@Aut(E_i),%Symmetry

0003 P_ALLOC     #(p−1)/24

0004 E_TEST      ?1/|Aut(E_i)|

0005 D_REALIZE   SUM

0006 Q_CHECK

0007 JTRUE       admissible,admit

0008 JMP         reject

admit:

0009 Q_ADMIT

0010 S_CLOSE

0011 HALT

reject:

0012 Q_PROJECT   !Residual

0013 Q_RETURN    !Residual

0014 HALT
```

---

# Round-Trip Requirement

A compliant transformation satisfies:

```text
Artifact
    ↓

Bytecode

    ↓

Runtime

    ↓

Disassembly

    ↓

Bytecode'

    ↓

Artifact'
```

where:

```text
Artifact' ≈ Artifact
```

under admissible Γ and Q transformations.

---

# Core Principle

```text
SID/PED Bytecode
    is the executable form
    of the Portability IR.
```

All runtimes execute the same relational program.

Only the realization differs.
