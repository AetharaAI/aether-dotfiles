
  Recommended TRUTH.md shape:

  - Identity
      - project name
      - purpose
      - repo names
      - frontend path
      - backend path
  - Runtime
      - public domains
      - node/VM name
      - provider
  - Production topology
      - frontend serve path
      - backend service path
      - nginx/deploy path
      - key external dependencies
  - Current truth
      - what is live
      - what is enforced
      - what is intentionally not done yet
  - Operator rules
      - docs that must be updated
      - branch/merge expectations
      - deploy/rebuild commands
  - Known active work
      - current priority
      - current blockers
      - next verified targets

  Good rule:

  - PROJECT_STATE.md = detailed working state
  - CHANGELOG.md = historical changes
  - AGENTS.md = operating instructions for me/other agents
  - TRUTH.md = terse current reality snapshot

  The infra details you gave are exactly the kind of material that belongs in TRUTH.md, especially:

  - Tailscale IP 100.126.206.81
  - OVHcloud Public Cloud, Oregon, US
  - b3-32 CPU instance
  - frontend/backend repo locations
  - repo names
  - production ownership and operator expectations

  That is enough to formalize a stable TRUTH.md template the next time I touch either repo.
