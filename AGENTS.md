# AGENTS.md

Guidance for AI coding agents working in this repository.

## What this repository is

A GitHub **template repository** for building [composite actions](https://docs.github.com/en/actions/sharing-automations/creating-actions/creating-a-composite-action).
It serves two roles at once:

1. **The template itself.** When someone creates a repository from it, `template-cleanup.yml` rewrites the placeholders and removes template-only files.
2. **A working sample action.** The root `action.yml` is a "Hello World" composite action that CI tests, and that is released as `ryohidaka/composite-action-template`.

There is a single `action.yml` for both roles. Its `name`, `author` and `description` hold placeholders, which are valid YAML strings, so CI can still run it with `uses: ./`. Do not reintroduce a separate template copy of `action.yml`.

## Layout

| Path                                          | Purpose                                                                                                                         |
| --------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------- |
| `action.yml`                                  | Sample composite action (inputs `who-to-greet`, output `random-number`); metadata uses placeholders                             |
| `scripts/`                                    | Shell scripts called by the action through `$GITHUB_ACTION_PATH` / `github.action_path`                                         |
| `templates/README.md`                         | README for generated repositories; copied over the root `README.md` with placeholders substituted                               |
| `.github/workflows/test.yml`                  | Runs the action with `uses: ./`                                                                                                 |
| `.github/workflows/format.yml`                | Formats `scripts/` with shfmt (`ryohidaka/action-sh-format`)                                                                    |
| `.github/workflows/release-please.yml`        | Bumps `uses:` versions, then runs release-please                                                                                |
| `.github/workflows/template-cleanup.yml`      | Runs `.github/scripts/template-cleanup.sh`, only in repositories generated from the template; must never act on this repository |
| `.github/scripts/`                            | Repository maintenance scripts. Not part of the action: action runtime scripts belong in `scripts/`                             |
| `.github/workflows/dependabot-auto-merge.yml` | Auto-merges Dependabot patch and minor updates                                                                                  |
| `.release-please-config.jsonc`                | release-please options (not applied yet: the workflow passes `release-type`, which makes release-please ignore `config-file`)   |

## Template placeholders

`template-cleanup.yml` replaces these in `templates/README.md` (written to `README.md`) and in `action.yml` (in place):

| Placeholder      | Value                                                     |
| ---------------- | --------------------------------------------------------- |
| `%NAME%`         | Repository name, e.g. `action-foo-bar`                    |
| `%AUTHOR%`       | Repository owner                                          |
| `%DESCRIPTION%`  | Repository description                                    |
| `%DISPLAY_NAME%` | Name without the `action-` prefix, title-cased: `Foo Bar` |
| `%NAME_SHORT%`   | Name without the `action-` prefix: `foo-bar`              |

It then deletes `templates/`, `LICENSE`, `CHANGELOG.md`, `.github/FUNDING.yml`, the workflow and the script.
The logic lives in `.github/scripts/template-cleanup.sh`; you can try it locally on a copy of the repository:

```sh
GITHUB_REPOSITORY=octo/action-foo-bar DESCRIPTION="Example" .github/scripts/template-cleanup.sh
```

If you add a template-only file, add it to the removal list in that script.

## Tools and checks

Tools are defined in `mise.toml`, and [hk](https://hk.jdx.dev/) runs them as Git hooks (`hk.pkl`). Steps:

- `actionlint`: lints workflows, including shellcheck on `run:` blocks
- `oxfmt`: formats YAML, JSON, Markdown and TOML (`CHANGELOG.md` is ignored in `.oxfmtrc.json`)
- `shellcheck`: lints shell scripts
- `shfmt`: formats shell scripts

Setup:

```sh
mise install   # also runs `hk install --mise` (postinstall hook) to enable the pre-commit hook
```

Before you finish a change, run:

```sh
hk check --all      # or `hk fix --all` to apply fixes
```

There are no local tests. The action is exercised by `.github/workflows/test.yml` on push and on pull requests to `main`.

## Conventions

### Composite actions and workflows

- Every `run:` step in a composite action needs `shell: bash`.
- Never interpolate `${{ inputs.* }}` or other untrusted expressions directly into `run:`. Pass them through `env:` and quote the variable, as the `Set Greeting` step does.
- Quote shell variables, including `"$GITHUB_OUTPUT"`.
- Pin actions to a version tag. Dependabot (`.github/dependabot.yml`) groups all action updates weekly.
- Give workflows least-privilege `permissions:`.

### Commits and releases

- Use [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `chore:`, ...). release-please derives versions and `CHANGELOG.md` from them.
- Start the subject with a lowercase letter and do not end it with a period, e.g. `fix: quote variables in template cleanup`.
- release-please runs with `release-type: simple` and reads the current version from Git tags. `feat` bumps the minor version.
- Do not edit `CHANGELOG.md` by hand. The version in the README usage example is bumped by `ryohidaka/action-bump-uses`.
