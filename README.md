# Design Engineering Toolkit

A curated toolkit for AI-assisted design and visual engineering. It routes work to focused skills and upstream projects for websites, apps, dashboards/NOC interfaces, presentations, technical diagrams, and design QA.

## Structure

- skills/design-router/ — Hermes-compatible routing skill and decision policy.
- sources/ — upstream project catalog and a script to fetch recommended repositories into one folder.

## Upstream projects

The catalog lists 17 upstream projects. The fetch script clones the 14 selected repositories for local review into sources/upstream/, one directory per project. Each clone retains its own Git history and license files. The repositories are not combined under a single license or automatically installed into Hermes.

See skills/design-router/SKILL.md to use the router.
