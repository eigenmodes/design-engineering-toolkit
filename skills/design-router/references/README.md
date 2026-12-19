# Source catalog

- sources.yaml is the canonical registry.
- routing.yaml defines selection policy.
- Run bash sources/fetch_sources.sh to clone the 14 selected upstream repositories into sources/upstream/, each in its own directory.

Each clone retains its own .git metadata and upstream LICENSE/NOTICE files. This script does not combine their code under one license or install them into Hermes. Review license compatibility, dependencies, security, and commit provenance before redistribution or production use.
