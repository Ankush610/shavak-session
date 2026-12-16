#!/bin/bash
#SBATCH --job-name=vllm_infer
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --gres=gpu:1
#SBATCH --cpus-per-task=10
#SBATCH --partition=Standard
#SBATCH --output=./logs/logs_%j.out
#SBATCH --error=./logs/logs_%j.err
#SBATCH --time=02:00:00

echo "===================================="
echo "Job Name   : $SLURM_JOB_NAME"
echo "Node       : $SLURM_NODELIST"
echo "Nodes      : $SLURM_NNODES"
echo "GPUs/Node  : 1"
echo "Starting vLLM Server"
echo "===================================="

module purge
module load AIStack/vllm

# Ignore old Python packages in ~/.local, they clash with the vLLM module
export PYTHONNOUSERSITE=1
# vLLM compiles a small GPU helper on first start, so tell it where the CUDA compiler is
export CUDA_HOME=/home/apps/spack/opt/spack/linux-cascadelake/cuda-13.0.2-rh5dnk43gbeb4fzudekpt3i55tifb2vx

srun -u bash vllm-command.sh

echo "===================================="
echo "vLLM Server Stopped"
echo "===================================="
