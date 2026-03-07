#!/bin/bash
# Interactive Marlowe shell on the preempt partition.
# Use a basic account if you want to avoid charging GPU hours from a suffix-coded
# medium or large allocation.

set -euo pipefail

PROJECT_ID="m223813"
ACCOUNT="marlowe-${PROJECT_ID}"
PARTITION="preempt"
NODES=1
GPUS=4

srun -N "${NODES}" -G "${GPUS}" -A "${ACCOUNT}" -p "${PARTITION}" --pty bash
