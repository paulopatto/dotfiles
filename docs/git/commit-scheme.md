# Git commit scheme

Use [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/)
for every commit. Write the English subject using the rules below. The
[commit scheme agent](../../agents/commit-scheme.md) can draft a message
from the staged diff or review a draft.

## Title format

Use `type: subject` or `type(scope): subject`. Put one space after the colon.
A scope starts with a lowercase ASCII letter or digit and can also contain
periods, underscores, slashes, and hyphens. The 50-character limit includes
the prefix, scope, and spaces. Omit the final period. Use a
`BREAKING CHANGE: ...` footer for breaking changes.

| Type | Use it for |
| --- | --- |
| `feat` | A new feature |
| `fix` | A defect repair |
| `docs` | Documentation changes |
| `chore` | Routine maintenance |
| `ci` | Continuous integration changes |
| `refactor` | Code structure changes that preserve behavior |
| `test` | New or updated tests |
| `perf` | Performance improvements |
| `build` | Build tool or dependency changes |

## Simplified Technical English

- Use approved dictionary words with their approved meanings and parts of
  speech. Use established technical nouns and verbs where necessary.
- Start with a lowercase imperative verb and use active voice. Use the simple
  present in explanatory clauses.
- Use articles such as `a` and `the` where English requires them. Keep
  sentences short and express one concept per sentence.
- Break up long strings of nouns. For example, write `add a test for the hook`.

See the [ASD-STE100 standard](https://www.asd-ste100.org/assets/files/ASD-STE100_ISSUE9.pdf)
for the full writing rules and dictionary.

| Use | Avoid | Reason |
| --- | --- | --- |
| `feat(git): add a commit hook` | `feature(git): add a commit hook` | Use a supported type. |
| `fix: repair the hook` | `fix: repaired the hook` | Use the imperative. |
| `docs: update the guide` | `docs: atualizar o guia` | Write in English. |
| `test: add a test for the hook` | `test: add hook test.` | Use an article and omit the final period. |

## Install the hook

From the repository root, run these commands in each clone where you want
the check.

```sh
./installer/git-hooks.sh
git config --local --get core.hooksPath
```

The installer sets the repository's local hook path to `.githooks`. Running
it again leaves the same value. This replaces any existing local hook path.
The installer requires `.githooks/commit-msg` to exist and be executable, and
it stops with an error if the check fails.

On each commit, the hook checks the title format, length, printable ASCII,
final punctuation, and first word. Its verb list provides a basic check for
English and the imperative. Humans and agents still review the full subject
for grammar, approved vocabulary, and meaning.
