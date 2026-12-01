# RDGMFEQ Shared Runtime API (Compiler Form)

The portability boundary is:

```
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

The runtime API should therefore be defined at the SID/PED level, not at the Hamiltonian, Stack, or Clifford level.

```
SID/PED     = Portability IR
Γ           = Transport / Transpilation
Q           = Validation Gate
Runtime     = Interpretation Platform
Artifact    = Underlying relational object
```

This gives you a genuine:

```
One Artifact
      ↓
Many Representations
      ↓
One Portable IR
      ↓
Many Runtimes
```

architecture.

## Core Shared Runtime API

Every runtime must implement these operations.

### Structural API (SID)

```
S.NEW(id)      // Create structural object
S.CLOSE()      // Compute structural closure
S.MERGE(a,b)   // Collapse equivalent structures
S.PROJECT(x)   // Project to structural slice
```

**Meaning:** “What exists?”

### Interaction API (SID)

```
I.LINK(a,b,w)  // Create relation
I.UNLINK(a,b)  // Remove relation
I.PROP()       // Propagate interactions
I.CLOSE()      // Compute interaction closure
```

**Meaning:** “What affects what?”

### Dynamic API (SID/PED)

```
D.STEP(dt)     // Advance state
D.REALIZE(x)   // Realize admissible state
D.EVOLVE()     // Execute dynamic update
D.CLOSE()      // Compute dynamic closure
```

**Meaning:** “What changes?”

### Power API (PED)

```
P.ALLOC(x,v)   // Allocate capacity
P.RELEASE(x)   // Release capacity
P.TRANSFER(a,b,v)  // Move capacity
```

**Meaning:** “What is available?”

### Evaluation API (PED)

```
E.TEST(x)      // Evaluate admissibility
E.SCORE(x)     // Assign evaluation metric
E.SELECT(S)    // Choose admissible subset
```

**Meaning:** “What is allowed?”

## Γ Runtime Services

Γ performs representation transport and update.

```
Γ.UPDATE()         // Recompute global state
Γ.TRANSPLE(target) // Faithfully transpile
Γ.LOWER()          // Lower to runtime-specific form
Γ.RAISE()          // Recover portable form
```

**Meaning:** “How does representation change?”

## Q Validation Services

Q is **not** bytecode.  
Q is runtime validation.

```
Q.ADMIT(x)     // Accept state
Q.REJECT(x)    // Reject state
Q.PROJECT(x)   // Restore admissibility
Q.REDUCE(r)    // Reduce residual
Q.RETURN(r)    // Return residual
Q.CLOSE()      // Verify closure
Q.SIGNATURE(x) // Admit signature
```

**Meaning:** “Can this state exist?”

## Portable SID/PED Bytecode

Minimal instruction set:

```
S_NEW          // Create structural object
S_CLOSE        // Compute structural closure

I_LINK         // Create relation
I_PROP         // Propagate interactions

P_ALLOC        // Allocate capacity
P_TRANSFER     // Move capacity

E_TEST         // Evaluate admissibility

D_STEP         // Advance state
D_REALIZE      // Realize admissible state

GAMMA_UPDATE   // Recompute global state
GAMMA_TRANSPLE // Faithfully transpile

Q_CHECK        // Validate state
Q_RETURN       // Return residual
```

## Runtime Mappings

### Hamiltonian Runtime

| SID/PED Op   | Mapping                          |
|--------------|----------------------------------|
| `S_NEW`      | generalized coordinate           |
| `I_LINK`     | coupling term                    |
| `P_ALLOC`    | momentum allocation              |
| `E_TEST`     | energy-surface admissibility     |
| `D_STEP`     | Hamilton equations               |
| `Q_CHECK`    | conservation consistency         |

**Exposes:** Energy · Conservation · Phase Space

### Lagrangian Runtime

| SID/PED Op   | Mapping                          |
|--------------|----------------------------------|
| `S_NEW`      | configuration variable           |
| `I_LINK`     | interaction term                 |
| `P_ALLOC`    | action contribution              |
| `E_TEST`     | stationary-action check          |
| `D_STEP`     | Euler-Lagrange update            |
| `Q_CHECK`    | variational consistency          |

**Exposes:** Action · Path · Symmetry

### Clifford Runtime

| SID/PED Op   | Mapping                          |
|--------------|----------------------------------|
| `S_NEW`      | multivector                      |
| `I_LINK`     | geometric product                |
| `P_ALLOC`    | grade distribution               |
| `E_TEST`     | geometric admissibility          |
| `D_STEP`     | rotor evolution                  |
| `Q_CHECK`    | algebraic consistency            |

**Exposes:** Orientation · Rotation · Geometry

### Stack Runtime

| SID/PED Op   | Mapping                          |
|--------------|----------------------------------|
| `S_NEW`      | stack object                     |
| `I_LINK`     | morphism                         |
| `P_ALLOC`    | weighted contribution            |
| `E_TEST`     | automorphism weighting           |
| `D_STEP`     | stack accumulation               |
| `Q_CHECK`    | stack validity                   |

**Exposes:** Symmetry · Orbifolds · Weighted Counts

### RDGMFEQ (RME) Runtime

| SID/PED Op   | Mapping                          |
|--------------|----------------------------------|
| `S_NEW`      | realized structure               |
| `I_LINK`     | relational coupling              |
| `P_ALLOC`    | available capacity               |
| `E_TEST`     | admissibility                    |
| `D_STEP`     | realization dynamics             |
| `Q_CHECK`    | Q gate                           |
| `Q_RETURN`   | residual return                  |
| `Q_REDUCE`   | clipping reduction               |

**Exposes:** Realization · Memory · Residuals · Q-paths

## One Artifact Across All Runtimes

**Artifact:**

\[
\sum \frac{1}{|\mathrm{Aut}(E)|} = \frac{p-1}{24}
\]

**Portable SID/PED Bytecode:**

```
S_NEW(E_i)                    // Create structure for each E_i

I_LINK(E_i, Aut(E_i))         // Link structure to its automorphism group

P_ALLOC(total=(p−1)/24)       // Allocate total capacity equal to the sum

E_TEST(weight_i)              // Evaluate individual weights

D_REALIZE(                    // Realize the weighted sum
    Σ weight_i
)

Q_CHECK()                     // Validate the realized state

CLOSE()                       // Close the structure
```

**Runtime interpretations:**

- **Stack:** Orbifold-weighted counting.
- **Hamiltonian:** Conserved quantity distributed across admissible states.
- **Lagrangian:** Weighted path/action realization.
- **Clifford:** Symmetry classes as geometric equivalence structures.
- **RDGMFEQ:** Capacity → evaluation → realization → closure → residual return.

