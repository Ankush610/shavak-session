#!/bin/bash
#SBATCH --job-name=cifar_gpu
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
echo "Starting Single-GPU Training"
echo "===================================="

module load AIStack/pytorch

srun -u python -u train.py \
    --epochs=10 \
    --batch-size=32 \
    --lr=0.01 \
    --num-workers=8

echo "===================================="
echo "Training Completed"
echo "===================================="
