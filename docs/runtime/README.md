# RDGMFEQ Runtime Architecture

The runtime subsystem defines the portable execution architecture of RDGMFEQ.

The central principle is:

```text
One Artifact
      ↓
Many Representations
      ↓
One Portable IR
      ↓
Many Runtimes
```

Artifacts are transpiled into a common SID/PED portability layer, validated through Q, and realized through one or more target runtimes.

---

## Architecture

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
```

---

## Layer Stack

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

### Core Architecture

- ARTIFACT_OBJECT_MODEL.md
- PORTABILITY_IR.md
- BYTECODE_SPEC.md
- SHARED_RUNTIME_API.md
- Q_VALIDATION_LAYER.md

### Runtime Realization

- TARGET_RUNTIMES.md
- ONE_ARTIFACT_MANY_RUNTIMES.md

### Compiler Architecture

- MLIR_DIALECT_ARCHITECTURE.md
- LLVM_BACKEND_ARCHITECTURE.md

### Inspection and Recovery

- SID/SID_PED_DISASSEMBLER.md
- SID/SID_PED_Disassembler_Extension.md

---

## Core Responsibilities

```text
Artifact Object Model
    defines what exists

SID/PED Portability IR
    defines what is portable

Bytecode
    defines what is executable

Γ
    defines transport and lowering

Q
    defines admissibility

Runtime
    defines realization

Disassembler
    defines recovery
```

---

## Design Principle

```text
The artifact is primary.

Representations are secondary.

SID/PED is portable.

Q determines admissibility.

Runtimes determine realization.

Disassembly enables reconstruction.
```

The runtime subsystem therefore provides a common infrastructure for faithful transpilation, validation, execution, disassembly, and reconstruction across multiple representations and runtime environments.
