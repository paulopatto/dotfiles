# Pull request titles for the changelog

Write each PR title so a reader can understand the change without opening
the PR. Use `type(scope): description` with a lowercase type and a short,
lowercase scope for the affected area. Start the description with a lowercase
imperative verb and omit the final period. For a breaking change, put `!`
before the colon and describe the impact and migration in a
`BREAKING CHANGE:` entry in the PR body.
[Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/)

## Changelog sections

Choose the type by the primary purpose of the PR. The section names below
come from the [Release Drafter configuration](../../.github/release-drafter.conf.yaml).
Release Drafter groups entries by PR label.

| Type | Changelog section | Use for |
| --- | --- | --- |
| `feat` | Features | A new capability |
| `fix` | Bug Fixes | A correction to existing behavior |
| `docs` | Maintenance | Documentation |
| `perf` | Maintenance | A performance improvement |
| `refactor` | Maintenance | A structural change that preserves behavior |
| `build` | Maintenance | Build tools or dependencies |
| `ci` | Maintenance | Continuous integration |
| `test` | Maintenance | Test coverage or test behavior |
| `style` | Maintenance | Formatting |
| `chore` | Maintenance | Routine upkeep |
| `revert` | Maintenance | Reversal of an earlier change |

## ASD-STE100 writing rules

- Use approved dictionary words in their approved meanings and parts of
  speech. Use established technical nouns and verbs when the standard permits
  them. Use the same term for the same item.
- Use active voice and one action per title. Include articles where English
  needs them. Use prepositions to make long groups of nouns easier to read.
- Use American English spelling. Name the behavior, task, or information
  that changed. Keep implementation details in the PR body.

See the [ASD-STE100 writing rules and dictionary](https://www.asd-ste100.org/assets/files/ASD-STE100_ISSUE9.pdf).

## Examples

| Changelog-ready title | Weak title | Why the first works |
| --- | --- | --- |
| `feat(nvim): add a command to open recent files` | `feat(nvim): add a Lua function` | Names the command's purpose. |
| `fix(tmux): prevent data loss when a session closes` | `fix(tmux): change the exit handler` | Identifies the failure that the fix prevents. |
| `docs(git): show how to write a pull request title` | `docs(git): updated the Markdown files` | Names the task the guide covers and uses the imperative. |
| `perf(nvim): decrease the time to open large files` | `perf(nvim): optimize the file loader` | Identifies the operation that gets faster. |
| `feat(installer)!: require Bash 5 for installation` | `feat(installer): change the version test` | States the new requirement and flags the compatibility impact. |
