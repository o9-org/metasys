# Schwarz Metamodel Implementation

> **A Meta-Model to Interpret the Emergence, Evolution and Functioning of Viable Natural Systems**

[![Based on](https://img.shields.io/badge/Based%20on-Eric%20Schwarz%201993-blue)](https://doi.org/10.1007/978-3-642-78888-9_157)
[![Language](https://img.shields.io/badge/Language-Scheme-green)](https://www.scheme.org/)
[![OpenCog](https://img.shields.io/badge/Format-OpenCog%20Atomese-purple)](https://wiki.opencog.org/w/Atomese)

## Overview

This repository contains a comprehensive implementation of Eric Schwarz's metamodel for viable natural systems. The metamodel provides a unified framework for understanding the emergence, evolution, and functioning of self-organizing systems across multiple domains.

## Core Concepts

### Three Patterns

| Pattern | Description | Purpose |
|---------|-------------|---------|
| **Spiral of Self-Organization** | Four recurrent phases of change | Describes transformation processes |
| **Helix of Evolution** | 11 stages across 3 planes | Long-term evolution toward autonomy |
| **Six Cycles of Viable Systems** | 3 homogeneous + 3 heterogeneous cycles | Defines operational closure |

### Three Ontological Planes

```
┌─────────────────────────────────────────────────────────────┐
│  EXISTENTIAL PLANE (Totality/Whole)                         │
│  • Self-Reference → Referential Drift → Autogenesis         │
│  • Category: WHOLE                                          │
├─────────────────────────────────────────────────────────────┤
│  LOGICAL PLANE (Information/Relations)                      │
│  • Homeostasis → Information Drift → Autopoiesis            │
│  • Category: RELATIONS                                      │
├─────────────────────────────────────────────────────────────┤
│  PHYSICAL PLANE (Energy-Matter/Objects)                     │
│  • Non-Isolation → Entropic Drift → Morphogenesis           │
│  • Category: OBJECTS                                        │
└─────────────────────────────────────────────────────────────┘
         ↑
    Entropic Drift (only external input)
```

## Project Structure

```
schwarz-metamodel/
├── src/
│   ├── schwarz-metamodel.scm       # Core ontological primitives
│   ├── spiral-self-organization.scm # Spiral pattern simulation
│   ├── helix-evolution.scm          # Helix pattern simulation
│   ├── six-cycles.scm               # Six cycles implementation
│   └── schwarz-atomese.scm          # OpenCog Atomese representation
├── schemas/
│   ├── rest-api-schema.json         # GitHub REST API schema
│   ├── graphql-schema.json          # GitHub GraphQL schema
│   ├── graphql-introspection.graphql
│   └── graphql-full-introspection.graphql
├── diagrams/
│   ├── spiral-self-organization.mmd  # Mermaid diagram
│   ├── spiral-self-organization.png  # Rendered PNG
│   ├── helix-evolution.mmd
│   ├── helix-evolution.png
│   ├── six-cycles.mmd
│   └── six-cycles.png
└── docs/
    └── SCHWARZ_METAMODEL.md          # Comprehensive documentation
```

## Key Features

### 1. Spiral of Self-Organization

The spiral describes nine phases of system transformation:

1. **Stability** (Level N)
2. **Tropic Drift** (Entropic/Actualization)
3. **Tensions** (Gradients form)
4. **Instability** (Non-linear conditions)
5. **Fluctuations** (ALEA - random events)
6. **Bifurcation** (Causality break)
7. **Three Outcomes**: Destructuration (7a), Type 1 Change (7b), Type 2 Change (7c)
8. **Selection** (Complexity emergence)
9. **New Stability** (Level N+1)

### 2. Helix of Evolution

Eleven stages across three planes:

**Physical Plane (1-4):**
- Non-Isolation → Entropic Drift → Feedback Loops → **Morphogenesis**

**Logical Plane (5-8):**
- Homeostasis → Information Drift → Positive Logic Cycles → **Autopoiesis**

**Existential Plane (9-11):**
- Self-Reference → Referential Drift → **Autogenesis**

### 3. Six Cycles of Viable Systems

**Homogeneous Cycles (same nature):**
1. Matter Recycling (Physical)
2. Homeostatic Loop (Logical)
3. Autoreferential Loop (Existential)

**Heterogeneous Cycles (different nature):**
4. Morphogenetic Loop (Physical parameters)
5. Autopoietic Loop (Physical ↔ Logical)
6. Autogenetic Metaloop (Logical ↔ Existential)

## Fundamental Principles

### Entropic Drift
> Universal trend toward the more probable - spontaneous increase of entropy leading to uniformity, disorder, and death.

### Operational Closure
> Existence of closed loops in the network of logical organization - the relational obstacle that enables systems to resist entropic drift.

**Key Insight:** These two principles are **mutually causated** - the drift toward disorder and the emergence of order create each other.

## Applications

The metamodel has been successfully applied to:

| Domain | Application |
|--------|-------------|
| **Astrophysics** | Big Bang, space-time auto-production |
| **Evolutionary Biology** | Species emergence, diversification |
| **Ecology** | Ecosystem succession, climate adaptation |
| **Anthropology** | Initiation rites, consciousness transformation |
| **Psychology** | Personal development through crises |
| **Cognitive Sciences** | Paradigm shifts, theory evolution |

## Viability Levels

```
Autonomous ──┐
             │ All 6 cycles at high strength
Conscious ───┤
             │ All 6 cycles active
Living ──────┤
             │ Cycles 1, 2, 4, 5 active
Physical ────┘
             │ Cycle 1 (Matter Recycling) active
```

## Integration

### OpenCog Atomese

The implementation includes OpenCog Atomese representation for integration with cognitive architectures:

```scheme
(ConceptNode "Schwarz-Metamodel")
(MemberLink (ConceptNode "Pattern-Spiral") (ConceptNode "Schwarz-Metamodel"))
(MemberLink (ConceptNode "Pattern-Helix") (ConceptNode "Schwarz-Metamodel"))
(MemberLink (ConceptNode "Pattern-SixCycles") (ConceptNode "Schwarz-Metamodel"))
```

### GitHub API Schemas

Local copies of GitHub API schemas are included for schema management:
- REST API: `schemas/rest-api-schema.json` (11.6 MB)
- GraphQL: `schemas/graphql-schema.json` (1.7 MB)

## References

1. Schwarz, E. (1993a). *A Coherent and Holistic Metamodel for the Functioning and Evolution of Viable Systems. An Application to Human Societies.* Proceedings of the 4th International Symposium on Systems Research Informatics and Cybernetics, Baden-Baden.

2. Schwarz, E. (1993b). *Systems Science: A Possible Bridge between Conceptual Knowledge and Spiritual Experience. The Case of Consciousness.* Proceedings of the 4th International Symposium on Systems Research Informatics and Cybernetics, Baden-Baden.

3. Maturana, H. & Varela, F. (1980). *Autopoiesis and Cognition: The Realization of the Living.*

4. Prigogine, I. & Stengers, I. (1984). *Order Out of Chaos: Man's New Dialogue with Nature.*

## License

MIT License - See LICENSE file for details.

---

*Part of the o9-orgs project - Integrating systems theory with cognitive architecture development.*
