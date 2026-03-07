#!/bin/bash
# Medium-project GPU batch template for Stanford Marlowe.
# Replace the placeholder account suffix only after verifying the correct medium
# project association and current partition limits.

#SBATCH --job-name=marlowe-batch-gpu
#SBATCH -p batch
#SBATCH --nodes=1
#SBATCH -A marlowe-PROJECT_ID-pm01
#SBATCH -G 8
#SBATCH --time=24:00:00
#SBATCH --output=%x-%j.out
#SBATCH --error=%x-%j.err

set -euo pipefail

module load slurm
module load nvhpc
module load cudnn/cuda12/9.3.0.75

# If MPI jobs fail with network fabric or component errors, try:
# module load gcc/64

srun YOUR_PROGRAM YOUR_ARGS
