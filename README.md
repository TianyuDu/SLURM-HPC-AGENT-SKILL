# SLURM HPC Agent Skills

Portable Agent Skills for operating Slurm-managed HPC clusters across OpenCode, Claude Code, and Codex.

This repo keeps each installable skill in its own directory so the skill directory name matches the required frontmatter name.

## Included skills

- `slurm-hpc-operator/` - generic, portable Slurm workflow for discovery, validation, submission, monitoring, and diagnosis across clusters
- `marlowe-slurm-operator/` - Stanford Marlowe-specific Slurm workflow with local account suffixes, partition defaults, module setup, and GPU-hour guidance

## What the skill does

- Discovers cluster facts before proposing site-specific commands
- Validates partitions, accounts, QoS, limits, hardware, and GRES instead of guessing
- Guides safe job submission with `sbatch`, `salloc`, and `srun`
- Monitors running and pending work with `squeue`, `scontrol`, and `sstat`
- Reviews finished jobs with `sacct`
- Surfaces missing visibility when `sacctmgr`, `sshare`, or accounting data are restricted

## Repo layout

```text
marlowe-slurm-operator/
├── SKILL.md
├── references/
│   └── marlowe-reference.md
└── templates/
    ├── batch-gpu.sbatch
    ├── hero-gpu.sbatch
    └── preempt-interactive.sh

slurm-hpc-operator/
├── SKILL.md
├── references/
│   ├── command-map.md
│   ├── pending-reasons.md
│   └── site-customization.md
└── templates/
    ├── array-job.sbatch
    ├── cpu-job.sbatch
    └── gpu-job.sbatch
```

## Install

Copy the skill directory you want into the skill location used by your tool. The same path pattern applies to both `slurm-hpc-operator/` and `marlowe-slurm-operator/`.

### OpenCode

- Project-local: `.opencode/skills/slurm-hpc-operator/`
- Global: `~/.config/opencode/skills/slurm-hpc-operator/`

### Claude Code

- Project-local: `.claude/skills/slurm-hpc-operator/`
- Global: `~/.claude/skills/slurm-hpc-operator/`

### Codex

- Project-local: `.agents/skills/slurm-hpc-operator/`
- Global: `~/.agents/skills/slurm-hpc-operator/`

Examples from this repo root:

```bash
mkdir -p ~/.config/opencode/skills
cp -R slurm-hpc-operator ~/.config/opencode/skills/
cp -R marlowe-slurm-operator ~/.config/opencode/skills/
```

## Usage ideas

- "Inspect this Slurm cluster and summarize verified partitions, limits, and GPU options."
- "Validate this `sbatch` script without submitting it."
- "Why is job `12345` pending?"
- "Generate a portable GPU batch script after discovering cluster GRES."
- "Show what job `12345` did after it finished."

Marlowe-specific examples:

- "Inspect Marlowe and tell me which account suffix I need for `batch`."
- "Prepare a Marlowe `sbatch` script for the `hero` partition."
- "Will this Marlowe preempt job burn GPU hours?"
- "Track GPU-hour usage for `marlowe-m223813-pm01`."

## Customization

Before using the generic skill heavily on one site, add your local conventions to `slurm-hpc-operator/references/site-customization.md`.

Good local additions include:

- preferred accounts, partitions, or QoS naming patterns
- module environment setup
- scratch and project filesystem guidance
- container runtime conventions
- MPI launcher expectations
- site-specific submission templates

## Validation

If you have the reference validator installed:

```bash
skills-ref validate ./slurm-hpc-operator
skills-ref validate ./marlowe-slurm-operator
```

Also smoke-test the skill on a real cluster with read-only discovery commands plus `sbatch --test-only` or `srun --test-only`.

## Future `awesome-agent-skills` submission

Do not submit the generic skill until it has real public usage and cluster-tested documentation.

- Suggested category: `Development and Testing`
- Suggested PR title: `Add skill: TianyuDu/slurm-hpc-operator`
- Suggested entry:

```markdown
- **[TianyuDu/slurm-hpc-operator](https://github.com/TianyuDu/SLURM-HPC-AGENT-SKILL/tree/main/slurm-hpc-operator)** - Slurm cluster discovery, job submission, monitoring, and debugging
```
