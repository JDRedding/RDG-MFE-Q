## Relation to Existing Compiler Systems

The RDGMFEQ portability layer is conceptually closer to
MLIR than to conventional LLVM IR.

Representations (equation, stack, Hamiltonian,
graph, narrative, etc.) act similarly to dialects.

SID/PED acts as a common relational portability IR.

Γ performs transport and lowering between
representations.

Q performs admissibility validation and residual
management before runtime realization.

Target runtimes provide alternative execution and
interpretation environments for the same portable IR.
