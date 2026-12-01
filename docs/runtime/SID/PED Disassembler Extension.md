# SID/PED Disassembler Extension

## Opcode Semantics

Every opcode has:

```text
OPCODE
    semantics
    operands
    result
```

The semantics are runtime-independent.

---

### Structural Opcodes

#### S_NEW

```text
S_NEW(obj)
```

Semantics:

```text
Admit structural object into the IR.
```

Input:

```text
ObjectRef
```

Output:

```text
StructureNode
```

---

#### S_MERGE

```text
S_MERGE(a,b)
```

Semantics:

```text
Collapse equivalent structures.
```

Input:

```text
StructureNode
StructureNode
```

Output:

```text
StructureNode
```

---

#### S_CLOSE

```text
S_CLOSE()
```

Semantics:

```text
Compute structural closure.
```

---

### Interaction Opcodes

#### I_LINK

```text
I_LINK(a,b,type)
```

Semantics:

```text
Create directed relation.
```

Examples:

```text
Definition

Coupling

Dependency

Symmetry
```

---

#### I_PROP

```text
I_PROP()
```

Semantics:

```text
Propagate interaction closure.
```

---

### PED Opcodes

#### P_ALLOC

```text
P_ALLOC(target,value)
```

Semantics:

```text
Assign available capacity.
```

Example:

```text
P_ALLOC(total,(p−1)/24)
```

---

#### P_TRANSFER

```text
P_TRANSFER(a,b,v)
```

Semantics:

```text
Move capacity.
```

---

#### E_TEST

```text
E_TEST(x)
```

Semantics:

```text
Evaluate admissibility.
```

Example:

```text
1/|Aut(E)|
```

---

#### D_REALIZE

```text
D_REALIZE(x)
```

Semantics:

```text
Convert admissible state into realization.
```

---

#### D_STEP

```text
D_STEP(dt)
```

Semantics:

```text
Advance dynamic state.
```

---

### Γ Opcodes

#### GAMMA_UPDATE

```text
GAMMA_UPDATE()
```

Semantics:

```text
Recompute state.
```

---

#### GAMMA_TRANSPLE

```text
GAMMA_TRANSPLE(target)
```

Semantics:

```text
Transport representation.
```

Examples:

```text
Stack → SID/PED

Hamiltonian → SID/PED

SID/PED → Clifford
```

---

### Q Opcodes

#### Q_CHECK

```text
Q_CHECK()
```

Semantics:

```text
Verify admissibility.
```

Result:

```text
PASS
FAIL
```

---

#### Q_REDUCE

```text
Q_REDUCE(r)
```

Semantics:

```text
Reduce residual.
```

---

#### Q_RETURN

```text
Q_RETURN(r)
```

Semantics:

```text
Return residual to Q□.
```

---

## Operand Types

### Structural

```text
@Node
```

Structural object.

Examples:

```text
@E_i
@Aut(E_i)
@Vertex
```

---

### Relations

```text
%Rel
```

Edge reference.

Examples:

```text
%Dependency
%Symmetry
%Coupling
```

---

### Capacity

```text
#Cap
```

Power/capacity quantity.

Examples:

```text
#(p−1)/24
#Momentum
#Action
```

---

### Evaluation

```text
?Eval
```

Evaluation coefficient.

Examples:

```text
?1/|Aut(E_i)|

?Weight
```

---

### Residual

```text
!Residual
```

Unresolved content.

Examples:

```text
!ProjectionLoss

!ClosureFailure

!TranslationResidual
```

---

## Nested Artifact Semantics

Artifacts are recursive.

A node may itself contain another artifact.

Example:

```text
Hamiltonian
    contains
        PDE

PDE
    contains
        Operator Graph

Operator Graph
    contains
        Relations
```

---

### Nested Listing Format

```text
ARTIFACT 0001

    ARTIFACT 0011

        ARTIFACT 0011.1
```

Example:

```text
ARTIFACT 0001
TYPE Hamiltonian

    ARTIFACT 0001.1
    TYPE PDE

        ARTIFACT 0001.1.1
        TYPE Relational Graph
```

Disassembler recursively descends.

---

### Nested Bytecode

```text
0001 ENTER_ARTIFACT Hamiltonian

0002 ENTER_ARTIFACT PDE

0003 S_NEW @Field

0004 I_LINK @Field,@Operator

0005 EXIT_ARTIFACT

0006 EXIT_ARTIFACT
```

---

# Objdump Style Listing

Example artifact:

```text
Σ 1/|Aut(E)| = (p−1)/24
```

Output:

```text
RDGMFEQ-SIDPED-OBJDUMP
Artifact:
    Eichler-Deuring Mass Formula

Source Runtime:
    Stack

Disassembly:

0000: S_NEW         @E_i
0001: S_NEW         @Aut(E_i)

0002: I_LINK        @E_i,@Aut(E_i),%Symmetry

0003: P_ALLOC       #TOTAL,#(p−1)/24

0004: E_TEST        ?1/|Aut(E_i)|

0005: D_REALIZE     SUM

0006: D_STEP        ACCUMULATE

0007: Q_CHECK       Closure

0008: Q_ADMIT       State

0009: S_CLOSE

0010: END
```

---

## Annotated View

```text
0000: S_NEW      @E_i
      Structure:
      supersingular vertex

0002: I_LINK     @E_i,@Aut(E_i)
      Symmetry relation

0003: P_ALLOC    #(p−1)/24
      Total capacity

0004: E_TEST     ?1/|Aut(E_i)|
      Evaluation coefficient

0005: D_REALIZE
      Realization

0007: Q_CHECK
      Admissibility

0008: Q_ADMIT
      Accepted

0009: S_CLOSE
      Closure complete
```

---

## Round-Trip Test

```text
Artifact
    ↓

Disassemble

    ↓

SID/PED Listing

    ↓

Reassemble

    ↓

Artifact'
```

Requirement:

```text
Artifact' ≈ Artifact
```

The disassembler is therefore the primary reverse-engineering tool of the RDGMFEQ runtime and serves as the operational machinery behind Mathematical Archaeology.

# Opcode Validation Table

Every opcode must satisfy validation rules before reaching runtime execution.

Validation is performed by:

```text
Q.CHECK()
```

and may produce:

```text
PASS

REJECT

PROJECT

REDUCE

RETURN
```

---

## Structural Validation

| Opcode | Required Operands | Validation Rule | Failure |
|----------|----------|----------|----------|
| S_NEW | @Node | Unique object identifier | Duplicate node |
| S_MERGE | @Node,@Node | Both nodes exist | Missing object |
| S_CLOSE | none | Structural graph connected | Closure failure |

---

## Interaction Validation

| Opcode | Required Operands | Validation Rule | Failure |
|----------|----------|----------|----------|
| I_LINK | @Node,@Node,%Rel | Endpoints exist | Invalid relation |
| I_UNLINK | @Node,@Node | Relation exists | Missing relation |
| I_PROP | none | Interaction graph valid | Propagation failure |
| I_CLOSE | none | Closure computable | Incomplete closure |

---

## PED Validation

| Opcode | Required Operands | Validation Rule | Failure |
|----------|----------|----------|----------|
| P_ALLOC | #Cap | Capacity defined | Undefined capacity |
| P_TRANSFER | #Cap | Conservation constraint satisfied | Capacity violation |
| E_TEST | ?Eval | Evaluation computable | Evaluation failure |
| D_REALIZE | state | Admissible realization | Q rejection |
| D_STEP | dt | Dynamic update valid | Invalid transition |

---

## Γ Validation

| Opcode | Required Operands | Validation Rule |
|----------|----------|----------|
| GAMMA_UPDATE | none | State recomputable |
| GAMMA_TRANSPLE | target | Mapping exists |
| GAMMA_LOWER | target | Legal lowering |
| GAMMA_RAISE | source | Reconstructable |

---

## Q Validation

| Opcode | Required Operands | Validation Rule |
|----------|----------|----------|
| Q_CHECK | state | Admissibility predicate |
| Q_PROJECT | state | Projection available |
| Q_REDUCE | residual | Reducible residual |
| Q_RETURN | residual | Return path exists |
| Q_SIGNATURE | state | Boundary signature valid |

---

# Labels

Labels provide symbolic control-flow targets.

Format:

```text
label_name:
```

Example:

```text
entry:

loop:

closure:

failure:
```

Disassembly:

```text
0000 entry:

0001 S_NEW @A

0002 I_LINK @A,@B

0003 JMP closure
```

---

# Label Namespace

Reserved labels:

```text
entry

closure

admit

reject

return_q

failure

end
```

User labels:

```text
user.*

artifact.*

runtime.*
```

Examples:

```text
user.summation

artifact.mass_formula

runtime.stack
```

---

# Control Flow Opcodes

The portability IR requires explicit control flow.

These are runtime-neutral.

---

## JMP

Unconditional jump.

```text
JMP label
```

Example:

```text
0010 JMP closure
```

---

## JTRUE

Branch on success.

```text
JTRUE condition,label
```

Example:

```text
Q_CHECK

JTRUE admissible,admit
```

---

## JFALSE

Branch on failure.

```text
JFALSE condition,label
```

Example:

```text
Q_CHECK

JFALSE admissible,reject
```

---

## CALL

Enter nested artifact.

```text
CALL artifact_id
```

Example:

```text
CALL supersingular_vertex
```

---

## RET

Return from nested artifact.

```text
RET
```

---

## HALT

Terminate execution.

```text
HALT
```

---

# Nested Artifact Control Flow

Artifacts are recursive.

Every artifact receives its own execution frame.

Example:

```text
ARTIFACT MassFormula

    CALL VertexWeight

    CALL VertexWeight

    RET
```

Disassembly:

```text
0000 CALL artifact.vertex_weight

0001 CALL artifact.vertex_weight

0002 D_REALIZE SUM

0003 RET
```

---

# Control Flow Graph (CFG)

The disassembler should emit control-flow information.

Example:

```text
entry
   ↓

S_NEW

   ↓

I_LINK

   ↓

Q_CHECK
 ↙       ↘

PASS    FAIL

 ↓        ↓

ADMIT  PROJECT

 ↓        ↓

END    RETURN_Q
```

---

# Objdump Style Listing With Control Flow

Example:

```text
RDGMFEQ-SIDPED-OBJDUMP

Artifact:
    Eichler-Deuring Mass Formula

Source Runtime:
    Stack

Control Flow:

entry:

0000 S_NEW       @E_i

0001 S_NEW       @Aut(E_i)

0002 I_LINK      @E_i,@Aut(E_i),%Symmetry

0003 P_ALLOC     #TOTAL,#(p−1)/24

0004 E_TEST      ?1/|Aut(E_i)|

0005 D_REALIZE   SUM

0006 Q_CHECK

0007 JTRUE       admissible,admit

0008 JMP         reject

admit:

0009 Q_SIGNATURE Closure

0010 S_CLOSE

0011 HALT

reject:

0012 Q_PROJECT   !Residual

0013 Q_REDUCE    !Residual

0014 Q_RETURN    !Residual

0015 HALT
```

---

# Validation States

Every disassembly block carries one of:

```text
VALID

PROJECTED

REDUCED

RETURNED

FAILED
```

Example:

```text
[VALID]

0000 S_NEW

0001 I_LINK

0002 Q_CHECK
```

or

```text
[RETURNED]

0012 Q_PROJECT

0013 Q_RETURN
```

---

# Round-Trip Guarantee

Control flow participates in reconstruction.

Requirement:

```text
Artifact
    ↓

Disassembly

    ↓

CFG + SID/PED Listing

    ↓

Reassembly

    ↓

Artifact'
```

where:

```text
Artifact' ≈ Artifact
```

and:

```text
CFG' ≈ CFG
```

up to admissible Γ-transforms and Q-projections.
