# Denis Konovalov

**Linux Systems Engineer · Independent AI Research · Efficient Computing**

I explore how AI systems can learn reusable skills, work with limited computing resources, and solve unfamiliar problems through reasoning, tools and experience.

[Research map](RESEARCH-MAP.md) · [Architecture details](ARCHITECTURE-OVERVIEW.md) · [Experiments](https://github.com/denis-linux/research)

## Research projects

| Project | What it does | Status |
| :--- | :--- | :--- |
| [**AGI**](https://github.com/denis-linux/AGI) | Explores how reasoning, memory, learning and tools can work together. | Research proposal |
| [**AI for Slow PC**](https://github.com/denis-linux/ai-for-slow-pc) | Runs open-weight language models on older computers. | Scripts · preliminary tests |
| [**Neuroprocessor**](https://github.com/denis-linux/neuroprocessor) | Explores turning solved tasks into reusable software skills. | Initial prototype |
| [**AI Coprocessor**](https://github.com/denis-linux/ai-coprocessor) | Delegates routine work to smaller models and ordinary programs. | Research proposal |
| [**Neural Network Optimization in C**](https://github.com/denis-linux/neural-network-optimization-c) | Experiments with memory, inference and small neural networks. | Experimental code |
| [**Research**](https://github.com/denis-linux/research) | Research notes, hypotheses, experiments and evidence. | Research collection |

## How the architecture works

![Proposed AGI architecture: lightweight models, specialized assistants and strategic reasoning](assets/agi-hierarchy.svg)

The idea is to use the simplest reliable tool for each task, reserve stronger models for unfamiliar problems, and reuse verified skills. The complete architecture and its proposed distributed execution model are described in [Architecture details](ARCHITECTURE-OVERVIEW.md). System-level benefits remain to be demonstrated.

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
