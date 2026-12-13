# Denis Konovalov

**Independent AI Research Engineer | Efficient AI & Neural Architectures | Linux / C**

I enjoy investigating how computational systems work, questioning existing approaches, formulating hypotheses and building experimental prototypes to test them. My main interests are alternative AI architectures, reasoning, resource-efficient machine learning and low-level computing.

## Featured project — [Linux Agent](https://github.com/denis-linux/linux-agent)

**Learn once. Execute repeatedly.** A model-independent Linux automation research prototype exploring procedural learning through executable memory. The agent accumulates reusable Python tools, task instructions and observed error lessons instead of repeatedly solving the same tasks through inference. It supports configurable OpenAI-compatible HTTP endpoints for local models and external APIs.

The current prototype demonstrates model-generated CPU temperature conversion code, independent fixture tests and subsequent reuse without inference. General-purpose tool synthesis and independent task verification remain research goals. This is external procedural learning, not weight fine-tuning.

[Source code and installation guide](https://github.com/denis-linux/linux-agent)

## Research projects

| Project | Research focus |
| --- | --- |
| [Linux Agent](https://github.com/denis-linux/linux-agent) | Procedural learning, tested executable memory and inference-free reuse of learned tools. |
| [Neuroprocessor](https://github.com/denis-linux/neuroprocessor) | Specialized neural models, instruction execution and external semantic memory. |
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
