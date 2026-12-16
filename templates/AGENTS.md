# AGENTS.md

Guidance for AI coding agents working in this repository.

## What this repository is

`%AUTHOR%/%NAME%`, a GitHub [composite action](https://docs.github.com/en/actions/sharing-automations/creating-actions/creating-a-composite-action): %DESCRIPTION%

## Layout

| Path                                          | Purpose                                                                                                         |
| --------------------------------------------- | --------------------------------------------------------------------------------------------------------------- |
| `action.yml`                                  | Action metadata (inputs, outputs) and its steps                                                                 |
| `.github/workflows/test.yml`                  | Runs the action with `uses: ./` on Ubuntu, macOS and Windows                                                    |
| `.github/workflows/lint.yml`                  | Runs `hk check --all` with the tools from `mise.toml`                                                           |
| `.github/workflows/release.yml`               | Run by hand: computes the next version with git-cliff, updates `CHANGELOG.md`, tags and creates a draft release |
| `.github/workflows/bump-uses.yml`             | On release publish, updates the version in the README usage example to the latest published release             |
| `.github/workflows/dependabot-auto-merge.yml` | Auto-merges Dependabot patch and minor updates                                                                  |
| `.github/scripts/`                            | Repository maintenance scripts. Not part of the action: action runtime scripts belong in `scripts/`             |
| `.github/dependabot.yml`                      | Weekly grouped updates of the actions used in workflows                                                         |
| `mise.toml`, `hk.pkl`, `.oxfmtrc.json`        | Development tools, Git hooks and formatter settings (see [Tools and checks](#tools-and-checks))                 |
| `cliff.toml`                                  | git-cliff configuration: changelog format and version bump rules                                                |
| `.gitattributes`                              | Checks files out with LF line endings, so `shell: bash` scripts also run on Windows runners                     |

When you change the inputs or outputs in `action.yml`, update the Usage, Inputs and Outputs sections of `README.md` and the checks in `.github/workflows/test.yml` to match.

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

There are no local tests. `.github/workflows/test.yml` runs the action on `ubuntu-latest`, `macos-latest` and `windows-latest` on push and on pull requests to `main`.
If the action does not support a runner OS, remove that OS from the matrix and say so in `README.md`.

## Conventions

### Composite actions and workflows

- Every `run:` step in a composite action needs `shell: bash`. Steps of workflows that run on Windows need it too, because the default shell there is PowerShell.
- Keep shell scripts portable across the runners in the test matrix: GNU tools on Linux, BSD tools on macOS, Git Bash on Windows. For example, avoid `sed -i` and other GNU-only options.
- Never interpolate `${{ inputs.* }}` or other untrusted expressions directly into `run:`. Pass them through `env:` and quote the variable.
- Put shell scripts the action runs in `scripts/` and call them through `$GITHUB_ACTION_PATH` / `github.action_path`.
- Quote shell variables, including `"$GITHUB_OUTPUT"`.
- Do not check out the caller's repository inside the action; callers check out what they need.
- Pin actions to a version tag. Dependabot (`.github/dependabot.yml`) groups all action updates weekly.
- Give workflows least-privilege `permissions:`.

### Commits and releases

- Use [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `chore:`, ...). git-cliff derives versions and `CHANGELOG.md` from them; only `feat`, `fix`, `perf`, `revert` and breaking changes are released and listed.
- Start the subject with a lowercase letter and do not end it with a period, e.g. `fix: quote variables in action.yml`.
- Versions come from Git tags (`vX.Y.Z`). Below 1.0.0, `feat` and `fix` bump the patch version and breaking changes bump the minor version (`[bump]` in `cliff.toml`). Without a tag, the first release is `v0.1.0`.
- To release, run the Release workflow from the Actions tab, then publish the draft release on GitHub. `.github/scripts/update-changelog.sh` adds the new entry below the title of `CHANGELOG.md`, and creates the file on the first release.
- Do not edit `CHANGELOG.md` by hand. Publishing a release runs `bump-uses.yml`, which bumps the version in the README usage example.
