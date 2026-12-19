# Design Engineering Toolkit

A curated toolkit for AI-assisted design, visual engineering, software development, and agents. It routes work to focused skills and upstream projects for websites, apps, dashboards/NOC interfaces, presentations, technical diagrams, design QA, coding, testing, code review, MCP, and agent building.

## Structure

- skills/design-router/ — Hermes-compatible routing skill and decision policy.
- sources/ — upstream project catalog and a script to fetch recommended repositories into one folder.

## Upstream projects

The catalog lists 17 design upstream projects, plus critical software-development and agent skills. The fetch script clones the 17 design repositories for local review into upstream/ (or a directory you pass as an argument), one directory per project. Upstream code is intentionally not vendored into this repository: an LLM uses the catalog and router to choose a skill, then fetches only that skill folder from upstream when it needs to execute it. Each clone retains its own Git history and license files. The repositories are not combined under a single license or automatically installed into Hermes.

See skills/design-router/SKILL.md to use the router.
