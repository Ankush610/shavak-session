#!/bin/bash
# Starts an OpenAI-style API server for the model.

# Use only the copy already in ~/.cache/huggingface (no download)
export HF_HUB_OFFLINE=1

# --host                    who can connect (127.0.0.1 = this machine only)
# --port                    server will be at http://localhost:8000
# --dtype                   number format of the weights (auto = read from the model)
# --max-model-len           max tokens per request (prompt + answer)
# --gpu-memory-utilization  fraction of GPU memory vLLM may use
# --max-num-seqs            max requests handled at the same time

vllm serve Qwen/Qwen3.5-9B \
    --host 127.0.0.1 \
    --port 8000 \
    --dtype auto \
    --max-model-len 8192 \
    --gpu-memory-utilization 0.90 \
    --max-num-seqs 16
