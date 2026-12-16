# composite-action-template

[![GitHub Release](https://img.shields.io/github/v/release/ryohidaka/composite-action-template)](https://github.com/ryohidaka/composite-action-template/releases/)
[![Test Action](https://github.com/ryohidaka/composite-action-template/actions/workflows/test.yml/badge.svg)](https://github.com/ryohidaka/composite-action-template/actions/workflows/test.yml)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](https://opensource.org/licenses/MIT)

[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/B0B6TVH92)

Template to create composite-action for GitHub Actions.

## Getting started

1. Click **Use this template** and create a repository. Name it `action-<name>` (e.g. `action-foo-bar`) and give it a description.
2. On the first push, the Template Cleanup workflow fills in the action name, author and description, replaces `README.md` and `AGENTS.md` with versions for your action, and removes the template-only files.
3. Add the inputs, outputs and steps of your action to `action.yml`. CI runs it on Ubuntu, macOS and Windows.

## Usage

```yml
steps:
  - uses: ryohidaka/composite-action-template@v0.4.3
```
