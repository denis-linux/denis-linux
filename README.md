# Denis Konovalov

**Linux Systems Engineer · Independent AI Research · Efficient Computing**

I explore how AI systems can learn reusable skills, work with limited computing resources, and solve unfamiliar problems through reasoning, tools and experience.

[Research map](RESEARCH-MAP.md) · [Architecture details](ARCHITECTURE-OVERVIEW.md) · [Experiments](https://github.com/denis-linux/research)

## ASI — Artificial Superintelligence

**New research direction: developing the mechanisms that improve intelligence itself.**

The goal is to investigate how AI systems can acquire new skills, transfer experience between domains, discover better algorithms and improve their efficiency through independently evaluated experiments. [Explore the ASI research program](https://github.com/denis-linux/AGI/blob/main/ASI-RESEARCH.md).

```mermaid
flowchart TD
    G["Goal and measurable plan"] --> B["Existing AI / AGI research foundation"]
    B --> D["Identify capability deficit"]
    D --> R["Find existing solutions and experience"]
    R --> A["Algorithms and candidate improvements"]
    A --> V["Independent tests"]
    V -->|Validated| S["Reusable skills and evidence"]
    S --> B
    V -->|Not validated| D
    V -->|Limit reached| H["Checkpoint / stop"]
    classDef core fill:#174d78,color:#fff,stroke:#174d78
    classDef research fill:#554184,color:#fff,stroke:#554184
    classDef evidence fill:#17654d,color:#fff,stroke:#17654d
    class G,B core
    class D,R,A research
    class V,S evidence
```

| Research area | Existing foundation |
| :--- | :--- |
| Recursive improvement | [RASI](https://github.com/denis-linux/methodology/blob/main/recursive-ai-self-improvement.md) · [IRI / GPE](https://github.com/denis-linux/methodology/blob/main/infinite-recursive-improvement.md) |
| Discovering better algorithms | [Algorithm Factory](https://github.com/denis-linux/algorithm-factory) · [Scientific Novelty Search](https://github.com/denis-linux/methodology/blob/main/scientific-novelty-methodology.md) |
| Learning and transfer | [Experience-First Intelligence](https://github.com/denis-linux/methodology/blob/main/experience-first-intelligence.md) · [AID](https://github.com/denis-linux/AGI/blob/main/ALGORITHMIC-INTELLIGENCE-TRAINING.md) |
| Prediction and efficient reasoning | [Simulation](https://github.com/denis-linux/AGI/blob/main/SIMULATION-PROJECT.md) · [IFA](https://github.com/denis-linux/AGI/blob/main/INTELLIGENCE-FIRST-ARCHITECTURE.md) |
| Goal-directed execution | [GPS / GEM](https://github.com/denis-linux/methodology/blob/main/goal-to-execution-methodology.md) · [HDI](https://github.com/denis-linux/AGI/blob/main/HETEROGENEOUS-DISTRIBUTED-INTELLIGENCE.md) |

**Status:** long-term research program; neither AGI nor ASI has been demonstrated. Improvement requires independent tests, fixed constraints, human oversight and rollback. [Full methodology and capability map](https://github.com/denis-linux/AGI/blob/main/ASI-RESEARCH.md).

## Research projects

| Project | What it does | Status |
| :--- | :--- | :--- |
| [**ASI Research**](https://github.com/denis-linux/AGI/blob/main/ASI-RESEARCH.md) | Investigates measurable improvement of intelligence itself. | Research direction |
| [**AGI**](https://github.com/denis-linux/AGI) | Explores how reasoning, memory, learning and tools can work together. | Research proposal |
| [**AI for Slow PC**](https://github.com/denis-linux/ai-for-slow-pc) | Runs open-weight language models on older computers. | Scripts · preliminary tests |
| [**Neuroprocessor**](https://github.com/denis-linux/neuroprocessor) | Explores turning solved tasks into reusable software skills. | Initial prototype |
| [**AI Coprocessor**](https://github.com/denis-linux/ai-coprocessor) | Delegates routine work to smaller models and ordinary programs. | Research proposal |
| [**Neural Network Optimization in C**](https://github.com/denis-linux/neural-network-optimization-c) | Experiments with memory, inference and small neural networks. | Experimental code |
| [**Research**](https://github.com/denis-linux/research) | Research notes, hypotheses, experiments and evidence. | Research collection |

## How the architecture works

![Proposed AGI architecture: lightweight models, specialized assistants and strategic reasoning](assets/agi-hierarchy.svg)

The idea is to use the simplest reliable tool for each task, reserve stronger models for unfamiliar problems, and reuse verified skills. The complete architecture and its proposed distributed execution model are described in [Architecture details](ARCHITECTURE-OVERVIEW.md). System-level benefits remain to be demonstrated.

## Intelligence hierarchy — choose the smallest sufficient model

```mermaid
flowchart TD
    U["Client prompt"] --> L["Tier 1 — lightweight model<br/>Recognize intent and known capabilities"]
    L --> K{"Can solve reliably?"}
    K -->|Yes| T["Direct answer / verified instruction / Python skill"]
    K -->|No or uncertain| A["Tier 2 — Assist AGI<br/>General problem solving"]
    A --> AH["Small specialist LLMs"]
    A --> AS["Semantic search and memory"]
    A --> AT["Programs and ordinary tools"]
    AH --> J["Assist integrates results"]
    AS --> J
    AT --> J
    J --> C{"Can Assist complete and verify?"}
    C -->|Yes| V["Validate result"]
    C -->|No or uncertain| D["Tier 3 — Advisor AGI<br/>Maximum-capability strategic model"]
    D --> DH["Powerful specialist LLMs<br/>Research, architecture, mathematics, engineering"]
    D --> DT["Full authorized tool and skill catalog"]
    DH --> I["Advisor integrates and verifies guidance"]
    DT --> I
    I -->|Guidance or completed result| A
    T --> V
    V -->|Accepted| O["Response Generator / direct output"]
    V -->|Failed: escalate within budget| E["Escalation controller"]
    E -->|From tier 1| A
    E -->|From tier 2| D
    E -->|Tier 3 exhausted| P["Partial result / clarification"]
    O --> U2["Client receives result"]
    P --> U2
    classDef light fill:#17654d,color:#fff,stroke:#17654d
    classDef assist fill:#554184,color:#fff,stroke:#554184
    classDef advisor fill:#174d78,color:#fff,stroke:#174d78
    class L,T light
    class A,AH,AS,AT,J assist
    class D,DH,DT,I advisor
```

## Distributed intelligence — independent machines working in parallel

```mermaid
flowchart TD
    U[Client request] --> C[Coordinator / task DAG]
    subgraph N1[Machine 1 - CPU]
        R[Research specialist]
        R --> R1[Local search and tools]
    end
    subgraph N2[Machine 2 - CPU or GPU]
        A[Architecture specialist]
    end
    subgraph N3[Machine 3 - GPU]
        E[Engineering specialist]
    end
    subgraph N4[Machine 4 - CPU]
        H[Independent helper]
        V[Verifier]
    end
    C --> R
    C --> A
    C --> E
    A --> H
    R --> J[Result integration]
    H --> A
    A --> J
    E --> J
    J --> V
    V --> O[Verified response]
```

## Strategic intelligence — recursive delegation

```mermaid
flowchart TD
    U["Human: goals and constraints"] --> G
    subgraph ROOT["AGI — strategic core"]
        direction TB
        F["Local attention controller"] --> G["Large, highly capable LLM<br/>Specialized in strategy and decision-making"]
        G --> D["Task delegation and coordination"]
    end
    D --> R
    D --> A
    D --> P
    subgraph RESEARCH["Research unit"]
        direction TB
        R["Researcher AI + local attention"]
        R --> R1["Hypothesis AI"]
        R --> R2["Scientific reviewer AI"]
        R --> RT["Search, databases, experiments"]
    end
    subgraph ARCH["Architecture unit"]
        direction TB
        A["Architect AI + local attention"]
        A --> A1["Decomposition AI"]
        A --> A2["Interface design AI"]
        A --> AT["DAG, schemas, simulators"]
    end
    subgraph ENG["Engineering unit"]
        direction TB
        P["Programmer AI + local attention"]
        P --> P1["Debugger AI"]
        P --> P2["Optimizer AI"]
        P --> PT["Compiler, profiler, tests"]
    end
    R1 --> RH["Further AI helpers / tools"]
    A1 --> AH["Further AI helpers / tools"]
    P1 --> PH["Further AI helpers / tools"]
    classDef root fill:#174d78,color:#fff,stroke:#174d78
    classDef specialist fill:#17654d,color:#fff,stroke:#17654d
    classDef helper fill:#554184,color:#fff,stroke:#554184
    class G,F,D root
    class R,A,P specialist
    class R1,R2,A1,A2,P1,P2 helper
```

These diagrams describe the proposed architecture, not a measured system-level result. See [Architecture details](ARCHITECTURE-OVERVIEW.md) for the full technical explanation.

## Selected preliminary results

| Experiment | Reported result |
| :--- | :--- |
| [Efficient local inference](https://github.com/denis-linux/ai-for-slow-pc) | 11.4 tokens/s CPU-only vs. 30.1 tokens/s hybrid, GPT-OSS-20B on Xeon + RTX 3050, short-prompt tests |
| [LNNR](https://github.com/denis-linux/neural-network-optimization-c/tree/main/LNNR) | 14.29–25% reduction in intermediate-buffer memory on selected networks; no demonstrated end-to-end speedup |
| [TinyTalk Reason](https://github.com/denis-linux/neural-network-optimization-c/tree/main/TinyTalk_Reason) | 78.17% intent classification on the reported held-out Russian MASSIVE subset (60 intents) |
| [Fixed-point reinforcement learning](https://github.com/denis-linux/neural-network-optimization-c/tree/main/Doom_Fixed_Point_V4) | Up to 725 environment steps/s in the reported V3 CPU experiment |

These are previously reported project-specific measurements, not independently reproduced results from this profile update. See the linked projects for scope and limitations.

## Research tools and directions

| Area | Explore |
| :--- | :--- |
| Research methods | [Methodology](https://github.com/denis-linux/methodology) |
| Reusable algorithms | [Algorithm Factory](https://github.com/denis-linux/algorithm-factory) |
| Learning from experience | [AI Learning from Feedback](https://github.com/denis-linux/ai-learning-from-feedback) |
| Real-time reinforcement learning | [Physical Atari — upstream fork](https://github.com/denis-linux/physical-atari-rlc) |
| Practical applications | [Practical Idea Generator](https://github.com/denis-linux/practical-idea-generator) |

## Open-source work

[Grok-1 experiments / upstream PR](https://github.com/xai-org/grok-1/pull/463) · [llama.cpp fork](https://github.com/denis-linux/llama.cpp) · [llama-tq](https://github.com/denis-linux/llama-tq) · [Linux driver template](https://github.com/denis-linux/usb_driver_template)

## Technical background

C/C11 · Python · Bash · Linux kernel · x86-64 · SIMD/AVX2 · perf/ftrace · inference · memory optimization · benchmarking

Interested in research engineering and R&D collaboration in efficient AI, learning systems and experimental computing.

[Full research map](RESEARCH-MAP.md) · [Repository backup instructions](GITHUB-BACKUP.md)
