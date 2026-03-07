#!/bin/bash
# Large-project GPU batch template for Stanford Marlowe.
# Replace the placeholder account suffix only after verifying the correct large
# project association and current partition limits.

#SBATCH --job-name=marlowe-hero-gpu
#SBATCH -p hero
#SBATCH --nodes=1
#SBATCH -A marlowe-PROJECT_ID-pl01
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
