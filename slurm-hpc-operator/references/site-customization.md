# Site customization

Use this file to record cluster-specific conventions that the base skill should not assume.

## Recommended local notes

Fill in these sections for each site you use regularly.

### Cluster identity

- cluster name:
- Slurm version:
- site docs URL:
- help desk or operations contact:

### Accounts and policy

- default project or allocation naming pattern:
- common partitions:
- allowed QoS values:
- common wall-time expectations:
- submit and running job limits if known:
- whether `sacctmgr` and `sshare` are visible to regular users:

### Hardware and GRES

- common CPU partitions:
- GPU partitions:
- advertised GPU or GRES names:
- feature or constraint labels that users actually rely on:

### Environment setup

- module system commands:
- standard compiler or MPI stacks:
- container tooling:
- preferred launcher pattern inside batch scripts:

### Storage and data movement

- home filesystem guidance:
- scratch filesystem guidance:
- project storage guidance:
- purge policies:
- recommended staging commands or tools:

### Job templates and norms

- preferred output path pattern:
- site-approved `sbatch` template:
- site-approved GPU template:
- array-job limits or norms:
- notification or email expectations:

## How to use these notes

1. Keep the portable skill strict about discovery-first behavior.
2. Add only facts that are stable and verified on the site.
3. Update templates in `templates/` only after these conventions are verified.
4. If the site changes policy, update this file before relying on older scripts.

The base skill should still say "unknown" when current visibility is insufficient, even if this file contains older site notes.
