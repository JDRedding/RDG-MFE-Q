## MLIR Architecture

```
Artifact
    ↓
Dialect
    ↓
SID/PED IR
    ↓
Q Validation
    ↓
Target Runtime
```

### One Artifact Through The Dialect

**Artifact Lowering:**

```
Stack Representation
        ↓

rdg.s_new(E_i)

rdg.i_link(E_i, Aut(E_i))

ped.alloc((p−1)/24)

ped.eval(1/|Aut(E_i)|)

ped.realize(sum)

q.check()
```

Runtime-specific interpretations differ, but the SID/PED dialect remains stable.

```
Representations
        ↓

RDG/PED Dialects
        ↓

Q Validation
        ↓

Runtime Targets
```

### Dialects

```
rdg     Structure / Interaction / Dynamics
ped     Power / Evaluation / Dynamics
q       Admissibility / Residuals
gamma   Transport / Lowering
```

### Core Types

#### `rdg.graph`

```
!rdg.graph
```

Portable relational geometry.

Represents:

\[
G = (\mathrm{Obj}, \mathrm{Rel})
\]

#### `rdg.vertex`

```
!rdg.vertex
```

Object node.

#### `rdg.edge`

```
!rdg.edge
```

Directed relation.

#### `ped.capacity`

```
!ped.capacity
```

Capacity/power carrier.

#### `q.residual`

```
!q.residual
```

Residual content.

## SID ODS Operations

### `rdg.s_new`

```
rdg.s_new
```

Create structure.

**ODS sketch:**

```mlir
def RDG_SNewOp : RDG_Op<"s_new"> {
  let summary = "Create structural object";
}
```

### `rdg.i_link`

```
rdg.i_link
```

Create interaction.

**ODS sketch:**

```mlir
def RDG_ILinkOp : RDG_Op<"i_link"> {
  let summary = "Create relation";
}
```

### `rdg.d_step`

```
rdg.d_step
```

Advance dynamic state.

**ODS sketch:**

```mlir
def RDG_DStepOp : RDG_Op<"d_step"> {
  let summary = "Advance relational dynamics";
}
```

### `rdg.close`

```
rdg.close
```

Closure operation.

**ODS sketch:**

```mlir
def RDG_CloseOp : RDG_Op<"close"> {
  let summary = "Compute closure";
}
```

## PED ODS Operations

### `ped.alloc`

```
ped.alloc
```

Allocate capacity.

### `ped.transfer`

```
ped.transfer
```

Transfer capacity.

### `ped.eval`

```
ped.eval
```

Evaluate admissibility factor.

### `ped.realize`

```
ped.realize
```

Realize evaluated state.

## Γ Dialect

Γ is lowering/transport.

### `gamma.update`

```
gamma.update
```

Recompute graph state.

### `gamma.transpile`

```
gamma.transpile
```

Convert representation.

**Examples:**

```
Stack
    ↓
SID/PED

Hamiltonian
    ↓
SID/PED

Narrative
    ↓
SID/PED
```

## Q Residual Semantics

This is where I think your framework becomes genuinely distinct from ordinary MLIR verification.

Q is not just:

```
verifier
```

Q owns residual state.

### Residual Type

```
!q.residual
```

Represents:

- unresolved content
- closure failures
- projection remnants
- translation loss
- clipping artifacts

### `q.check`

```
q.check(state)
```

Returns:

```
admissible
or
inadmissible
```

### `q.project`

```
q.project(state)
```

Projects state back onto admissible manifold.

### `q.reduce`

```
q.reduce(residual)
```

Compress residual content.

### `q.return`

```
q.return(residual)
```

Return residual toward Q□.

This is the operation that has no obvious analogue in LLVM.

### `q.signature`

```
q.signature(state)
```

Admit boundary signature.

## Runtime Lowering

### Hamiltonian Runtime

```
rdg.s_new
    ↓
coordinate

ped.alloc
    ↓
momentum

ped.realize
    ↓
Hamilton flow
```

### Lagrangian Runtime

```
ped.alloc
    ↓
action contribution

ped.realize
    ↓
Euler-Lagrange update
```

### Clifford Runtime

```
rdg.i_link
    ↓
geometric product

rdg.d_step
    ↓
rotor evolution
```

### Stack Runtime

```
ped.eval
    ↓
automorphism weighting

rdg.close
    ↓
orbifold closure
```

### RDGMFEQ Runtime

```
ped.alloc
    ↓
capacity

ped.eval
    ↓
admissibility

ped.realize
    ↓
realization

q.return
    ↓
Q□ residual return
```
