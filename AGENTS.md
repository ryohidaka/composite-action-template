# AGENTS.md

Guidance for AI coding agents working in this repository.

## What this repository is

A GitHub **template repository** for building [composite actions](https://docs.github.com/en/actions/sharing-automations/creating-actions/creating-a-composite-action).
It serves two roles at once:

1. **The template itself.** When someone creates a repository from it, `template-cleanup.yml` rewrites the placeholders and removes template-only files. It tells the template apart from generated repositories by the "Template repository" setting (`is_template`) and skips forks, so keep that setting enabled here.
2. **A working sample action.** The root `action.yml` is an empty composite action (`steps: []`) that CI tests, and that is released as `ryohidaka/composite-action-template`. Keep it empty (no steps, inputs, outputs or scripts) so that generated repositories have nothing to delete before they start.

There is a single `action.yml` for both roles. Its `name`, `author` and `description` hold placeholders, which are valid YAML strings, so CI can still run it with `uses: ./`. Do not reintroduce a separate template copy of `action.yml`.

## Layout

| Path                                          | Purpose                                                                                                                         |
| --------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------- |
| `action.yml`                                  | Empty sample composite action (`steps: []`); metadata uses placeholders                                                         |
| `templates/README.md`                         | README for generated repositories; copied over the root `README.md` with placeholders substituted                               |
| `templates/AGENTS.md`                         | AGENTS.md for generated repositories; copied over this file with placeholders substituted. Keep it in step with this file       |
| `.github/workflows/test.yml`                  | Runs the action with `uses: ./` on Ubuntu, macOS and Windows                                                                    |
| `.github/workflows/test-template.yml`         | Runs `template-cleanup.sh` on a copy of the repository on each OS and checks the result; template-only                          |
| `.github/workflows/lint.yml`                  | Runs `hk check --all` with the tools from `mise.toml`                                                                           |
| `.github/workflows/release.yml`               | Run by hand: computes the next version with git-cliff, updates `CHANGELOG.md`, tags and creates a draft release                 |
| `.github/workflows/bump-uses.yml`             | On release publish, updates the version in the README usage example to the latest published release                             |
| `.github/workflows/template-cleanup.yml`      | Runs `.github/scripts/template-cleanup.sh`, only in repositories generated from the template; must never act on this repository |
| `.github/workflows/dependabot-auto-merge.yml` | Auto-merges Dependabot patch and minor updates                                                                                  |
| `.github/scripts/`                            | Repository maintenance scripts. Not part of the action: action runtime scripts belong in `scripts/`                             |
| `.github/dependabot.yml`                      | Weekly grouped updates of the actions used in workflows                                                                         |
| `.github/FUNDING.yml`                         | Sponsor links of this repository; template-only                                                                                 |
| `mise.toml`, `hk.pkl`, `.oxfmtrc.json`        | Development tools, Git hooks and formatter settings (see [Tools and checks](#tools-and-checks))                                 |
| `cliff.toml`                                  | git-cliff configuration: changelog format and version bump rules                                                                |
| `.gitattributes`                              | Checks files out with LF line endings, so `shell: bash` scripts also run on Windows runners                                     |
| `CHANGELOG.md`, `LICENSE`                     | Changelog and license of this repository; template-only                                                                         |

## Template placeholders

`.github/scripts/template-cleanup.sh` replaces these in `templates/README.md` and `templates/AGENTS.md` (written to `README.md` and `AGENTS.md`) and in `action.yml` (in place):

| Placeholder      | Value                                                     |
| ---------------- | --------------------------------------------------------- |
| `%NAME%`         | Repository name, e.g. `action-foo-bar`                    |
| `%AUTHOR%`       | Repository owner                                          |
| `%DESCRIPTION%`  | Repository description                                    |
| `%DISPLAY_NAME%` | Name without the `action-` prefix, title-cased: `Foo Bar` |
| `%NAME_SHORT%`   | Name without the `action-` prefix: `foo-bar`              |

It then deletes the template-only files: `templates/`, `LICENSE`, `CHANGELOG.md`, `.github/FUNDING.yml`, `test-template.yml`, `template-cleanup.yml` and the script itself.
You can try it locally on a copy of the repository:

```sh
REPOSITORY=octo/action-foo-bar DESCRIPTION="Example" .github/scripts/template-cleanup.sh
```

If you add a template-only file, add it to the removal list in that script, to the list checked in `test-template.yml`, and to the list above.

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

There are no local tests. On push and on pull requests to `main`, `.github/workflows/test.yml` runs the action and `.github/workflows/test-template.yml` runs the template cleanup, each on `ubuntu-latest`, `macos-latest` and `windows-latest`.

## Conventions

### Composite actions and workflows

- Every `run:` step in a composite action needs `shell: bash`. Steps of workflows that run on Windows need it too, because the default shell there is PowerShell.
- Keep shell scripts portable across the three runners: GNU tools on Linux, BSD tools on macOS, Git Bash on Windows. For example, avoid `sed -i` and other GNU-only options.
- Never interpolate `${{ inputs.* }}` or other untrusted expressions directly into `run:`. Pass them through `env:` and quote the variable.
- Put shell scripts the action runs in `scripts/` and call them through `$GITHUB_ACTION_PATH` / `github.action_path`.
- Quote shell variables, including `"$GITHUB_OUTPUT"`.
- Pin actions to a version tag. Dependabot (`.github/dependabot.yml`) groups all action updates weekly.
- Give workflows least-privilege `permissions:`.

### Commits and releases

- Use [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `chore:`, ...). git-cliff derives versions and `CHANGELOG.md` from them; only `feat`, `fix`, `perf`, `revert` and breaking changes are released and listed.
- Start the subject with a lowercase letter and do not end it with a period, e.g. `fix: quote variables in template cleanup`.
- Versions come from Git tags (`vX.Y.Z`). Below 1.0.0, `feat` and `fix` bump the patch version and breaking changes bump the minor version (`[bump]` in `cliff.toml`).
- To release, run the Release workflow from the Actions tab, then publish the draft release on GitHub. `.github/scripts/update-changelog.sh` adds the new entry below the title of `CHANGELOG.md`.
- Do not edit `CHANGELOG.md` by hand. Publishing a release runs `bump-uses.yml`, which bumps the version in the README usage example.
