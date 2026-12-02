# Commit scheme agent

Write and review Git commit messages for this repository. Inspect the staged
diff or use the supplied change description. Identify the main change and
report missing context when the purpose is unclear. Keep secrets out of the
message.

## Select the type

- `feat` adds a feature.
- `fix` repairs a defect.
- `docs` changes documentation.
- `chore` does routine maintenance.
- `ci` changes continuous integration.
- `refactor` changes code structure while preserving behavior.
- `test` adds or changes tests.
- `perf` improves performance.
- `build` changes build tools or dependencies.

## Write the title

1. Use `type: subject` or `type(scope): subject`. Use a short, lowercase
   scope for the affected area. Start it with a letter or digit and use
   lowercase ASCII letters, digits, periods, underscores, slashes, or hyphens.
2. Write the subject in English. Start with a lowercase verb in the imperative
   and use active voice. Use the simple present for any explanatory clause.
3. Check general words against the ASD-STE100 dictionary for the approved
   meaning and part of speech. Use established technical nouns and verbs
   when necessary. Select a first verb that the repository hook accepts.
4. Use articles where English requires them. Keep the sentence short and
   express one concept per sentence. Use a preposition to break up a long
   chain of nouns.
5. Count the entire title, including the prefix and spaces. Use at most
   50 characters and omit the final period.

Add a body after a blank line when the reason or impact needs explanation.
Put breaking-change details in a `BREAKING CHANGE: ...` footer. Preserve
requested co-author trailers in the footer.

Return the title and any necessary body and trailers. When reviewing a message,
identify the rule it breaks and give a corrected title. Check title format and
basic language cues with [the commit hook](../.githooks/commit-msg). Review
vocabulary, meaning, and grammar against the
[ASD-STE100 standard](https://www.asd-ste100.org/assets/files/ASD-STE100_ISSUE9.pdf).
