# Stanford Marlowe reference

Use this file when a task needs Stanford-specific cluster details beyond the compact workflow in `SKILL.md`.

## Overview

Stanford's Marlowe Computing Platform uses Slurm, but local account conventions, partition caps, module requirements, and usage policies matter. Slurm commands are portable; site policy is not. When current cluster output and this file disagree, trust the live cluster state and Stanford's current documentation.

## Account conventions

Marlowe uses accounts in this general form:

- Basic account: `marlowe-<project-id>`
- Medium-project account: `marlowe-<project-id>-pmXX`
- Large-project account: `marlowe-<project-id>-plXX`

Notes:

- Medium and large projects receive GPU-hour allocations tied to the suffix account.
- `batch` jobs require the correct medium suffix account.
- `hero` jobs require the correct large suffix account.
- Submitting to `preempt` with a suffix-coded account may consume GPU hours.
- If a valid account is omitted or malformed, Slurm may return `ACCOUNT ERROR: Did you remember to set your account?`.

## Documented partitions

These are documented defaults and must still be verified with `sinfo` and `scontrol show partition`.

### `preempt`

- intended for general basic access
- up to 8 nodes
- up to 12 hours runtime
- preemptible, with about 15 minutes notice when higher-priority work needs the node

### `batch`

- intended for medium projects
- up to 16 nodes
- up to 2 days runtime
- requires a valid medium suffix account such as `-pm01`

### `hero`

- intended for large projects
- up to 25 nodes
- up to 24 hours runtime
- requires a valid large suffix account such as `-pl01`

## Hardware summary

Marlowe is documented as an NVIDIA DGX H100 SuperPOD with DGX H100 nodes. A typical node is documented with:

- 2 x Intel Xeon Platinum 8480C CPUs
- 8 x NVIDIA H100 80 GB GPUs
- 2 TB memory
- 400 Gb/s network connectivity

Use these only as planning hints. Verify current node state and visible GRES with:

```bash
sinfo --Node --long
sinfo -o "%#P %.6D %G"
scontrol show node <node_name>
```

## Module and environment setup

Marlowe does not necessarily expose Slurm and CUDA tooling in the default shell environment. Typical job scripts load:

```bash
module load slurm
module load nvhpc
module load cudnn/cuda12/9.3.0.75
```

For MPI jobs that fail with network fabric or component errors, a documented workaround is:

```bash
module load gcc/64
```

Load it after `nvhpc`.

## Example commands

### Interactive shell with `srun`

```bash
srun -N <nodes> -G <gpus> -A marlowe-<project-id>[-<suffix>] -p <partition> --pty bash
```

Example for 1 node and 4 GPUs on `preempt` with a basic account:

```bash
srun -N 1 -G 4 -A marlowe-m223813 -p preempt --pty bash
```

### Interactive allocation with `salloc`

```bash
salloc -N <nodes> -A marlowe-<project-id>[-<suffix>] -p <partition> -t <time>
```

### Batch script with `sbatch`

```bash
#!/bin/sh
#SBATCH --job-name=<job_name>
#SBATCH -p <partition>
#SBATCH --nodes=<nodes>
#SBATCH -A marlowe-<project-id>[-<suffix>]
#SBATCH -G <gpus>
#SBATCH --time=<hh:mm:ss>
#SBATCH --output=<path-to-output>
#SBATCH --error=<path-to-error>

module load slurm
module load nvhpc
module load cudnn/cuda12/9.3.0.75

# Your commands here
```

## Monitoring and inspection

Use standard Slurm commands:

- `squeue -j <job_id> --start` - estimated start time for a pending job
- `scontrol show jobid=<job_id>` - detailed job state, pending reasons, and requested resources
- `sstat -j <job_id>` - running job usage
- `sacct -j <job_id>` - completed job accounting and exit status

Association and policy inspection may also be useful:

```bash
sacctmgr show assoc where user=$USER format=cluster,account,user,partition,defaultqos,qos,maxjobs,maxsubmitjobs,maxtresperjob,maxtrespernode,maxwall
sacctmgr show qos
```

If these commands are restricted, say so explicitly instead of inferring invisible limits.

## GPU-hour tracking

Medium and large projects consume GPU hours when using `batch` or `hero`. A suffix-coded `preempt` job may also consume GPU hours. Track usage with:

```bash
sreport cluster UserUtilizationByAccount -T gres/gpu Start=<YYYY-MM-DD> End=<YYYY-MM-DD> account=marlowe-<project-id>-<suffix> -t hours
```

Use the exact suffix that matches the charged project account.

## Code-server and login-node limitations

Interactive code-server sessions through Open OnDemand are documented as limited to:

- 4 CPU cores
- 12 GB memory
- 8 hours runtime
- no GPUs

For GPU work or larger jobs, use `srun`, `salloc`, or `sbatch` instead.

Do not run AI inference, compute benchmarks, or storage benchmarks on login nodes.

## Usage policy reminders

Stanford's general computer and network usage policy applies. Disallowed patterns include:

- bypassing login requirements with web tunnels or userspace VPNs
- intentionally degrading shared login, storage, or compute resources
- running AI inference on login nodes

When a requested workflow looks policy-sensitive, steer the user toward compliant Slurm jobs rather than login-node workarounds.

## Safe workflow summary

1. discover live cluster state with `scontrol`, `sinfo`, and `sacctmgr`
2. confirm the correct Marlowe account and suffix
3. check partition caps before choosing `preempt`, `batch`, or `hero`
4. write explicit resource requests
5. load the required modules in the job script
6. dry-run when possible
7. monitor the job with standard Slurm tools
8. track GPU-hour usage for suffix-coded accounts
