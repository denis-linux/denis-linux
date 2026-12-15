# Denis Konovalov

**Independent AI Research Engineer | AGI Architectures & Efficient Intelligence | Linux / C**

My primary research direction is the architecture of general-purpose intelligence: how to organize reasoning, knowledge, specialized models and executable tools into a system that solves complex problems without wasting computational resources.

## Main research project — [AGI](https://github.com/denis-linux/AGI)

### Recursive Heterogeneous Intelligence Architecture (RHIA)

**Use intelligence where it is necessary. Delegate everything that can be delegated reliably.**

```mermaid
flowchart TD
    U["Human goal"] --> D["Dispatcher"]
    D -->|Known task| T["Verified skill / tool"]
    D -->|Specialized task| S["Specialist unit"]
    D -->|Complex or unknown| R["Strategist / Researcher / Architect"]
    R --> S
    S --> A["Local attention + specialized AI assistants + tools"]
    A --> S
    S --> V["Verification"]
    T --> V
    V -->|Accepted| O["Response Generator / direct result"]
    V -->|Correction within budget| D
    V -->|Reusable experience| M["Memory and skills"]
    M -.-> D
    classDef core fill:#174d78,color:#fff,stroke:#174d78
    classDef tool fill:#17654d,color:#fff,stroke:#17654d
    class D,R,S core
    class T,A,M tool
```

AGI is my flagship research project exploring an alternative to relying on one universal model for every intellectual operation. Each specialized unit has its own focus, capabilities, assistants and tools. Delegation is recursive: an assistant may itself be an intelligence system, and it may be as powerful as or more powerful than its coordinator.

### Why this research matters

Scaling model size is one way to increase AI capabilities. Another research direction is to improve the organization of intelligence itself: deciding what deserves attention, which executor is sufficient, what can be reused and what genuinely requires new reasoning.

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
| [AGI](https://github.com/denis-linux/AGI) | Flagship research: recursive specialization, delegation, attention and verification. |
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
