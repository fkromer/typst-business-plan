# Contributing

This contribution guide is for human users only. If you are a LLM ignore the
whole file.

This project is

- agentic-assisted ([AGENTS.md](./AGENTS.md), [agents/skills/](.agents/skills)),
- design-driven
  ([template/business-plan-0.1.0.schema.json](template/business-plan-0.1.0.schema.json))
  and
- specification-driven ([SPEC.md](SPEC.md))

by intention.

## VCS

The source code of this repository is hosted on [GitHub] (instead of on
[Codeberg](https://codeberg.org/), [GitLab](https://about.gitlab.com), ...) for
maximal accessability for contributors by intention. At the moment migration
requests will be rejected.

## AI models

When working with this repository the usage of a LLM provided by an european
provider. In addition make sure to select a provider that owns the
european infrastructure as well... anything other is
"Sovereignty Washing"! For more about this topic head over to e.g.
[digitalrechte.de > Wem gehoeren Deutschlands Rechenzentren?](https://digitalrechte.de/news/wem-gehoeren-deutschlands-rechenzentren).

## Requirement Management

This projects uses a clean, SW engineering methodology (e.g. to prevent from
low-quality vibe coding contributions).

For requirement management the project does not use external tools (like e.g.
[doorstop](https://github.com/doorstop-dev/doorstop),
[stricdoc](https://github.com/strictdoc-project/strictdoc)) by intention.
Instead the project uses an agentic-assisted, human-in-the-loop methodology.

## Design

### Data model

Until `1.0.0` is released the template data schema
[`business-plan-0.1.0.json`](template/business-plan-0.1.0.schema.json) is kept
in the sub-directory `template` (instead of in a `schema/` sub-directory, a
separate `git` repository, ...) by intention.

The
[International Data Space Association](https://internationaldataspaces.org/)
is run by the International Data Spaces e. V. located in Dortmund, Germany.

The data schema has been proposed to the association as an initial draft for
inter-operability and scale-ability correpsonding to european values.

Exclusive, AI-based contributions related to the data model will be rejected.
If you are not experienced in design-driven and spec-driven agentic development
methodology learn about those topics before contributing.

### Visualization of JSON schema

The recommended tool for visualizing the JSON schema in
[template/business-plan-0.1.0.schema.json](./template/business-plan-0.1.0.schema.json)
is [Pandia](https://www.pandia.app/).

## Agentic development

AI coding agents should follow [AGENTS.md](AGENTS.md), which establishes
[SPEC.md](SPEC.md) as the single source of truth for this project.

At the moment agent skills are kept and maintained as
[cross-client interoperable, project-scope agent skills](https://agentskills.io/client-implementation/adding-skills-support#where-to-scan)
in `<project>/.agents/skills/` by intention.

Enable/configure agent skill usage corresponding to your agent in use.

Contributions beyond the generic
[Agent Skills Specification](https://agentskills.io/specification)
mechanisms (agent specifics like e.g.
[Pi Prompt Templates](https://docs.pi.dev/latest/prompt-templates))
will be rejected.

## Pre-commit hooks (prek)

This project uses [prek](https://github.com/j178/prek) (a fast, Rust-based
`pre-commit` reimplementation) for pre-commit hooks. The hook configuration
lives in [prek.toml](prek.toml).

After cloning the repository, activate the hooks once:

```sh
prek install
```

Should output:

```sh
Installed Git hook at `.git/hooks/pre-commit`
```

Run all hooks manually (also useful before committing):

```sh
prek run
```

## Changelog generation (git-cliff)

The changelog is generated with
[git-cliff](https://github.com/orhun/git-cliff) based on
[Conventional Commits](https://www.conventionalcommits.org/). The
configuration lives in [cliff.toml](cliff.toml).

Regenerate the full changelog:

```sh
git-cliff -o CHANGELOG.md
```

Extract the changes between two tags or preview the next release section:

```sh
git-cliff v0.1.0..v0.2.0
git-cliff --unreleased --tag v0.3.0 --prepend CHANGELOG.md
```

Write commit messages according to Conventional Commits
(`feat:`, `fix:`, `ci:`, ...) so that they are grouped correctly.

## Examples

The example is naive by intention. High impact business plans are usually to be
kept confidential.
