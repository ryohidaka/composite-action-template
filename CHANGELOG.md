# Changelog

## [0.5.0](https://github.com/ryohidaka/composite-action-template/compare/v0.4.4...v0.5.0) (2026-12-16)


### ⚠ BREAKING CHANGES

* reduce the sample action to an empty composite action ([b2cfe6c](https://github.com/ryohidaka/composite-action-template/commit/b2cfe6c2dee167d31acf55df18ee935cc41e91f7))

## [0.4.4](https://github.com/ryohidaka/composite-action-template/compare/v0.4.3...v0.4.4) (2026-12-16)


### Features

* generate AGENTS.md for repositories created from the template ([dc88918](https://github.com/ryohidaka/composite-action-template/commit/dc88918d7ea5c3ec63905bf209e89355b1800683))


### Bug Fixes

* add shebang to goodbye.sh ([55c4fd4](https://github.com/ryohidaka/composite-action-template/commit/55c4fd4d0fa99b0590be7a5bd77685338eaa0d1a))
* escape placeholder values in template cleanup ([aecf84b](https://github.com/ryohidaka/composite-action-template/commit/aecf84be767491729ec5a3e671c545b57e0dd321))
* stop checking out the caller's repository in the action ([478a7ed](https://github.com/ryohidaka/composite-action-template/commit/478a7edd0e7cf96fa8be2e80d7e9707a88435e19))
* detect the template repository by its settings in template cleanup ([7bd5f85](https://github.com/ryohidaka/composite-action-template/commit/7bd5f857899bb85cd674d2d436a0f3296f4dfccb))
* keep the template cleanup test out of generated repositories ([1a1aefe](https://github.com/ryohidaka/composite-action-template/commit/1a1aefe7daa15f0b3d4b6baab4d286f48bfd7b91))
* remove AGENTS.md in template cleanup ([652cdff](https://github.com/ryohidaka/composite-action-template/commit/652cdff75c46d981e753908c3fd35ef58135e221))

## [0.4.3](https://github.com/ryohidaka/composite-action-template/compare/v0.4.2...v0.4.3) (2025-12-12)


### Bug Fixes

* Bump version before release-please ([1cb2e63](https://github.com/ryohidaka/composite-action-template/commit/1cb2e63d7b4079e40519465c94df07fa70952329))

## [0.4.2](https://github.com/ryohidaka/composite-action-template/compare/v0.4.1...v0.4.2) (2025-12-12)


### Bug Fixes

* Bump actions/checkout ([9ddd1e9](https://github.com/ryohidaka/composite-action-template/commit/9ddd1e9529a2fb3f929e49abed07f5fafb08ab3f))

## [0.4.1](https://github.com/ryohidaka/composite-action-template/compare/v0.4.0...v0.4.1) (2025-04-28)


### Bug Fixes

* Changed the method of obtaining action_path. ([37b1772](https://github.com/ryohidaka/composite-action-template/commit/37b17728259f72c15ea05d4621225ce64fb30c91))
* Fixed process to replace NameShort. ([d19ea58](https://github.com/ryohidaka/composite-action-template/commit/d19ea58d9b79d78945b243550638c339d89ac568))

## [0.4.0](https://github.com/ryohidaka/composite-action-template/compare/v0.3.1...v0.4.0) (2025-04-28)


### Features

* Add process to replace DisplayName. ([f40b487](https://github.com/ryohidaka/composite-action-template/commit/f40b4875bfc996c28cc9d2cfd3a1368cd845d304))
* Add process to replace NameShort. ([6f85ea3](https://github.com/ryohidaka/composite-action-template/commit/6f85ea34d7cafe50a0c1dc33783240dfb29129df))


### Bug Fixes

* Change job name for usage. ([6f6533a](https://github.com/ryohidaka/composite-action-template/commit/6f6533a6fab019b29085df7d79cd48bc2711d05a))

## [0.3.1](https://github.com/ryohidaka/composite-action-template/compare/v0.3.0...v0.3.1) (2024-10-02)


### Bug Fixes

* Fix step to set GitHub Actions path. ([f4529a7](https://github.com/ryohidaka/composite-action-template/commit/f4529a7546597b975ac827bb274923740ded0c8b))

## [0.3.0](https://github.com/ryohidaka/composite-action-template/compare/v0.2.0...v0.3.0) (2024-09-17)


### Features

* Add step to checkout repository. ([77d600c](https://github.com/ryohidaka/composite-action-template/commit/77d600cdc3a91d78f0377e6c77fa3f799e3485de))


### Bug Fixes

* Fix step to set GitHub Actions path. ([82c9be7](https://github.com/ryohidaka/composite-action-template/commit/82c9be79711509a5a824e0eea882e0c9d4958c03))

## [0.2.0](https://github.com/ryohidaka/composite-action-template/compare/v0.1.2...v0.2.0) (2024-09-12)


### Features

* Add step to checkout repository. ([fca5e62](https://github.com/ryohidaka/composite-action-template/commit/fca5e621b7d7a4d289a0de7a9c2c71b3fd84540e))


### Bug Fixes

* Fixed path of `goodbye.sh`. ([6cbca79](https://github.com/ryohidaka/composite-action-template/commit/6cbca7941ecd89842024ca7e30cfbd5dcde80043))

## [0.1.2](https://github.com/ryohidaka/composite-action-template/compare/v0.1.1...v0.1.2) (2024-09-10)


### Miscellaneous Chores

* release 0.1.2 ([02b0363](https://github.com/ryohidaka/composite-action-template/commit/02b0363a66cd49ee8f7fae7a351dafb335330470))

## [0.1.1](https://github.com/ryohidaka/composite-action-template/compare/v0.1.0...v0.1.1) (2024-09-10)


### Bug Fixes

* Move goodbye.sh to the scripts directory. ([f261b61](https://github.com/ryohidaka/composite-action-template/commit/f261b61ae16f0441ce36ef170807d5018cb0a6c1))

## 0.1.0 (2024-08-16)


### Features

* Add sample action. ([9d0469b](https://github.com/ryohidaka/composite-action-template/commit/9d0469b2d00bfc11adebe94b26ec8953c618a388))
* Add templates for action.yml and README. ([00ef865](https://github.com/ryohidaka/composite-action-template/commit/00ef865db2b38c732974b24427457c33f1c30656))


### Miscellaneous Chores

* release 0.1.0 ([bf2ec52](https://github.com/ryohidaka/composite-action-template/commit/bf2ec522ae13bc357798dccb32532f68523e1149))
