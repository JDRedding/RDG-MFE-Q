# RDG-MFE-Q Documentation

The RDG-MFE-Q framework consists of relational geometry (RDG),
momentum-flux dynamics (MFE), admissibility and residual management (Q),
and a portability/runtime architecture built around the SID/PED
intermediate representation.

---

# Documentation Layout

```text
docs/

├── rdg/
│   Relational Geometry
│
├── mfe/
│   Momentum Flux Engine
│
├── q/
│   Admissibility and Residuals
│
├── operators/
│   Core Operator Reference
│
├── runtime/
│   Portability IR and Runtime Architecture
│
└── legacy/
    Historical Material
```

---

# Runtime Architecture

The framework may be viewed as a portable relational runtime architecture.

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

# Runtime Documentation

## Architecture

- runtime/README.md
- runtime/ONE_ARTIFACT_MANY_RUNTIMES.md

## Core Runtime Specification

- runtime/ARTIFACT_OBJECT_MODEL.md
- runtime/PORTABILITY_IR.md
- runtime/BYTECODE_SPEC.md
- runtime/SHARED_RUNTIME_API.md
- runtime/Q_VALIDATION_LAYER.md

## Runtime Realization

- runtime/TARGET_RUNTIMES.md

## Compiler Architecture

- runtime/MLIR_DIALECT_ARCHITECTURE.md
- runtime/LLVM_BACKEND_ARCHITECTURE.md

## Inspection and Recovery

- runtime/SID/SID_PED_DISASSEMBLER.md
- runtime/SID/SID_PED_Disassembler_Extension.md

---

# Design Principle

```text
Artifact
      ↓
Many Representations
      ↓
One Portable IR
      ↓
Many Runtimes
```

The artifact is primary.

Representations, runtimes, and runtime realizations are
secondary views of the same underlying relational content.
