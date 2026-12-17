# Detailed research portfolio and architecture

[Back to profile](README.md) · [Research map](RESEARCH-MAP.md)

## Research introduction
**I investigate how AI agents can learn from experience and solve tasks efficiently with limited computing resources.** [Research map](RESEARCH-MAP.md) explains the projects, evidence and next experiments in plain language. [AGI](https://github.com/denis-linux/AGI) is an architectural proposal; [ai-for-slow-pc](https://github.com/denis-linux/ai-for-slow-pc) contains inference scripts and preliminary results. [Real-time learning research track](https://github.com/denis-linux/AGI/blob/main/KEEN-RESEARCH-ALIGNMENT.md) starts from an attributed upstream Physical Atari fork; reproduction pending. No claim of achieved AGI.

**Independent AI Research Engineer | AGI Architectures & Efficient Intelligence | Linux / C**

My primary research direction is the architecture of general-purpose intelligence: how to organize reasoning, knowledge, specialized models and executable tools into a system that solves complex problems without wasting computational resources.

## Main research project — [AGI](https://github.com/denis-linux/AGI)

### Recursive Heterogeneous Intelligence Architecture (RHIA)

**Use intelligence where it is necessary. Delegate everything that can be delegated reliably.**

![AGI visual hierarchy: Lightweight AI, Assist AGI, Advisor AGI, verification and skill reuse](assets/agi-hierarchy.svg)

## Core architectural advantage — distributed parallel intelligence

**RHIA is designed to parallelize intellectual work across independent machines, rather than requiring every cognitive operation to run inside one model on one computer.**

- **Recursive task-level parallelism:** independent specialists and their own helpers can execute concurrently at every level of the hierarchy.
- **Distributed deployment:** each cognitive unit can run as an independent service on a different physical machine, VM or container, with its own model, local attention and tools.
- **Heterogeneous hardware:** route work to suitable CPU-only nodes, GPU nodes or other accelerators according to capability, memory, availability and cost.
- **Horizontal scaling:** add workers or replicate busy specialists without requiring a larger monolithic model.
- **Minimum sufficient computation:** invoke only the models and tools required for the task; reuse verified executable skills instead of repeating inference.
- **Structured coordination:** exchange task descriptions, dependencies, constraints, evidence and results rather than requiring shared model weights or transferring every intermediate token.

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

This is task and workflow parallelism, distinct from tensor or pipeline parallelism inside a neural network. Independent branches can run simultaneously; dependent operations must wait for prerequisites. A dependency-aware scheduler, worker discovery, authenticated task transport, bounded retries, checkpoints and versioned memory are proposed implementation mechanisms. Deployment may start on a single computer and expand to a network of heterogeneous machines.

The central research question is whether distributing specialized intelligence improves useful work per unit of computation on resource-constrained hardware. Compare single-node and multi-node execution at matched quality using end-to-end latency, throughput, speedup, CPU/GPU time, memory, energy, network overhead and failure recovery. Speedup is limited by sequential dependencies, coordination overhead and load imbalance. Distributed RHIA is a proposed architecture, not yet a demonstrated system-level performance result.

## Request hierarchy — minimum sufficient intelligence first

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

| Tier | Brain | Available helpers | Responsibility |
|---|---|---|---|
| 1 — Lightweight model | Smallest sufficient LLM, e.g. Qwen3-0.6B/1.7B | Verified instructions, Python scripts, skill registry, simple tools | Solve known tasks directly; recognize when escalation is necessary |
| 2 — Assist AGI | More capable general-purpose LLM, e.g. Qwen3-4B/8B | Small specialist LLMs, semantic retrieval, memory, programs | Solve unfamiliar but manageable tasks, compose tools, request Advisor help when needed |
| 3 — Advisor AGI | Maximum available reasoning capability, strategy-specialized | Powerful specialist LLMs, recursive assistants and the full authorized tool catalog | Solve difficult or uncertain problems, develop strategy, advise Assist or return a verified solution |

Model sizes are illustrative candidates, not fixed requirements or validated capability thresholds. Advisor is the strategic core described below, not an additional fourth tier. Assist is a general problem-solving organism below it. All tiers have local attention, bounded permissions, and risk-appropriate verification.

### Escalation and return contract

1. The lightweight model receives every ordinary client prompt, retrieves relevant verified skills and checks their applicability. It answers directly when sufficient, including simple tasks that need no script.
2. Missing capability, failed validation, ambiguity that cannot be resolved locally, or excessive risk triggers escalation to Assist. Lack of a script alone does not require escalation if the answer is reliably known.
3. Assist uses its specialist models, semantic memory and programs. It escalates to Advisor with the original goal, constraints, attempted methods, evidence, remaining uncertainty and budget.
4. Advisor uses powerful specialists and all tools authorized for the task. It returns strategic guidance or a completed result to Assist. Assist executes or integrates the guidance without repeating work already completed.
5. The accepted result is returned to the client directly or through the Response Generator. Verified new skills may be registered for future lightweight execution after independent tests and approval.
6. Limit escalation attempts, tool calls and recursive depth. If Advisor cannot resolve the task, return an honest partial result or request clarification. Do not endlessly cycle between tiers.

Importance and difficulty are separate: a simple high-stakes request may need stronger verification or immediate escalation. A difficult low-value task may warrant a smaller budget or a discussion with the client. Never silently discard a legitimate request merely because it appears unimportant.

### Example routes

| Request | Route |
|---|---|
| Known unit conversion | Lightweight → verified Python skill → result |
| Familiar factual question | Lightweight → direct answer or retrieval → result |
| New routine automation | Lightweight → Assist → coder / tools → tests → result |
| Novel scientific problem | Lightweight → Assist → Advisor → powerful researcher / mathematician / tools → verified result |
| Repeated verified automation | Lightweight → registered skill → result, without Advisor |

Benchmark against a single powerful model with tools: measure correctness, false acceptance at lower tiers, unnecessary escalation, total compute, latency and risk-sensitive errors. The three-tier design is a research hypothesis.



## Advisor AGI — recursive strategic architecture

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

**AGI is led by a powerful strategic model. It delegates intellectual work to specialized AI units, each of which can delegate further to its own AI assistants and ordinary software tools.**

The Advisor root model is not a universal worker. Its proposed specialization is understanding goals, evaluating significance, choosing direction, allocating resources and making high-level decisions. Research, architecture, mathematics, programming and other domain work belong to specialized units. The hierarchy is one of responsibility, not model size: a specialist may be equally capable or stronger in its domain.




AGI is my flagship research project exploring an alternative to relying on one universal model for every intellectual operation. Each specialized unit has its own focus, capabilities, assistants and tools. Delegation is recursive: an assistant may itself be an intelligence system, and it may be as powerful as or more powerful than its coordinator.

### Why this research matters

Scaling model size is one way to increase AI capabilities. Another research direction is to improve the organization of intelligence itself: deciding what deserves attention, which executor is sufficient, what can be reused and what genuinely requires new reasoning.

- **Distributed parallelism:** execute independent cognitive tasks and recursive helpers concurrently across heterogeneous machines.
- **Computational efficiency:** avoid expensive inference for tasks that can be solved by smaller models, verified skills or deterministic programs.
- **Specialization:** combine complementary capabilities in research, mathematics, programming, planning and verification rather than requiring one model to excel at everything.
- **Reliability:** separate solution generation from verification, retain evidence and make delegation traceable.
- **Continual improvement:** turn validated recurring procedures into reusable executable skills.
- **Scientific discovery:** free strong reasoning models from routine operations so they can focus on unfamiliar problems, relationships, concepts and testable hypotheses.
- **Accessibility:** investigate whether heterogeneous execution can make advanced AI systems more practical on limited computing resources.

The architecture includes a mandatory local attention controller for each cognitive unit, significance assessment before optimization, and a dedicated response generator that separates reasoning from verbalization. The objective is to improve useful intelligence per unit of computation, not merely increase the number of agents.

**Research status:** architectural proposal and experimental roadmap, not a demonstrated AGI. System-level efficiency, reliability and scientific novelty remain to be established through controlled benchmarks and ablation studies.

[Explore the AGI architecture, diagrams and research documentation](https://github.com/denis-linux/AGI).

## Supporting flagship research projects

### [AI Coprocessor](https://github.com/denis-linux/ai-coprocessor)

**Use expensive intelligence only where it is necessary.**

A heterogeneous AI architecture exploring how specialized CPU-efficient models, algorithms and tools can offload work from large language models. The research focuses on fundamental intellectual operations, minimum sufficient compute, reasoning–generation decoupling, adaptive resource allocation and continual learning through specialized executors.

Current work consists of architectural hypotheses, analytical reviews and experimental plans; controlled system-level validation remains a research goal.

### [Neuroprocessor](https://github.com/denis-linux/neuroprocessor)

**Learn once. Execute repeatedly.**

An experimental architecture that turns successful solutions into reusable executable skills rather than repeatedly solving the same task through neural inference. It combines model-independent reasoning, procedural memory, semantic retrieval and an experimental MCP-backed knowledge service.

The initial Linux-based prototype demonstrates verified temperature conversion tool synthesis and subsequent reuse without inference. General-purpose skill synthesis, independent verification and universal routing remain research goals. This is external procedural learning, not weight fine-tuning.

AI Coprocessor and Neuroprocessor investigate two complementary mechanisms that support the broader AGI architecture: minimum sufficient execution and reuse of previously verified solutions.

## Research projects

| Project | Research focus |
| --- | --- |
| [AGI](https://github.com/denis-linux/AGI) | Flagship research: distributed parallel intelligence, recursive specialization, delegation, attention and verification. |
| [AI Coprocessor](https://github.com/denis-linux/ai-coprocessor) | Heterogeneous AI executors, fundamental intellectual operations and reasoning–generation decoupling. |
| [Neuroprocessor](https://github.com/denis-linux/neuroprocessor) | Executable procedural memory, semantic retrieval and inference-free reuse of verified skills. |
| [Linux Agent](https://github.com/denis-linux/linux-agent) | Initial Linux experimental platform for procedural learning and tested executable memory. |
| [Cloner](https://github.com/denis-linux/neuroprocessor/blob/main/CLONER.md) | Learning engineering strategies from unconventional software design decisions (research proposal). |
| [LNNR](https://github.com/denis-linux/neural-network-optimization-c/tree/main/LNNR) | Memory reuse and early termination of neural network computations. |
| [Integer LLM](https://github.com/denis-linux/neural-network-optimization-c/tree/main/Integer_LLM_V1) | Experimental integer autoregressive model and CPU training. |
| [TinyTalk C11](https://github.com/denis-linux/neural-network-optimization-c/tree/main/TinyTalk_C11) | Small neural networks trained from scratch. |
| [TinyTalk Reason](https://github.com/denis-linux/neural-network-optimization-c/tree/main/TinyTalk_Reason) | Intent recognition, dialogue memory and execution of operations. |
| [MiniAI](https://github.com/denis-linux/neural-network-optimization-c/tree/main/MiniAI) | Command processing and retrieval without large generative models. |
| [Semantic Search](https://github.com/denis-linux/neural-network-optimization-c/tree/main/MiniAI_Semantic_Search) | Local semantic retrieval and source-grounded answers. |
| [Extractive AI](https://github.com/denis-linux/neural-network-optimization-c/tree/main/MiniAI_Extractive) | Document indexing and retrieval-based question answering. |
| [Summarizer](https://github.com/denis-linux/neural-network-optimization-c/tree/main/MiniAI_Summarizer) | Extractive summarization using E5, LexRank and MMR. |
| [PhraseT9](https://github.com/denis-linux/neural-network-optimization-c/tree/main/PhraseT9) | Lightweight text prediction. |
| [Symbolic Search](https://github.com/denis-linux/neural-network-optimization-c/tree/main/SymbolicSearch_C) | Rule-based intent recognition without neural network training. |
| [Distributed AI](https://github.com/denis-linux/neural-network-optimization-c/tree/main/Distributed-AI-C) | Distributed neural network training in C. |
| [Fixed-Point Reinforcement Learning](https://github.com/denis-linux/neural-network-optimization-c/tree/main/Doom_Fixed_Point_V4) | Continuous adaptation of integer neural agents on CPU. |
| [AI for Slow PC](https://github.com/denis-linux/ai-for-slow-pc) | Efficient local LLM inference on older hardware, CPU/GPU hybrid execution and research tooling. |

I also investigate automated research workflows: literature retrieval, hypothesis generation, code generation, compilation, correctness testing and benchmarking.

## Selected experimental results

- **LNNR:** 14.29–25% reduction in intermediate-buffer memory on selected test networks. Early termination preserved classifications on tested inputs, but did not yield end-to-end acceleration in those experiments.
- **TinyTalk Reason:** 78.17% intent classification accuracy on a held-out Russian MASSIVE subset covering 60 intent types.
- **Fixed-point DQN:** up to 725 environment steps/s in the V3 CPU experiment on an Intel MacBook.
- **AI for Slow PC:** GPT-OSS-20B reached 11.4 tokens/s CPU-only and 30.1 tokens/s with hybrid execution on a Broadwell Xeon and RTX 3050 in short-prompt tests; these are preliminary measurements, not comprehensive benchmarks.

## Open-source research and contributions

- [Grok-1](https://github.com/denis-linux/grok-1) — sparse MoE execution and elimination of redundant expert computations. [Upstream PR #463](https://github.com/xai-org/grok-1/pull/463).
- [llama.cpp](https://github.com/denis-linux/llama.cpp) — low-level inference and AVX2 MXFP4 dequantization experiments.
- [llama-tq](https://github.com/denis-linux/llama-tq) — CPU training optimization.
- [Physical Atari RLC](https://github.com/denis-linux/physical-atari-rlc) — reinforcement learning system efficiency experiments.
- Linux kernel — low-level algorithm optimization, profiling and kernel-space development. [Driver template](https://github.com/denis-linux/usb_driver_template).

Experimental results and proposed contributions should not be interpreted as upstream acceptance or established scientific novelty. Research projects include both working prototypes and hypotheses awaiting validation.

## Technical background

C / C11 · Python · Bash · Linux kernel · x86-64 · SIMD / AVX2 · perf / ftrace · memory optimization · neural network inference and training · experimental benchmarking

## Research collaboration

Interested in research engineering and R&D opportunities focused on efficient AI, alternative neural architectures, ML systems and experimental computing.

## Repository backup

[GitHub backup — installation and recovery instructions](GITHUB-BACKUP.md) · [Backup script](scripts/backup-github.sh)
