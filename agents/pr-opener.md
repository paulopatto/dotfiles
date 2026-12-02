# Pull request opener agent

Open pull requests with GitHub CLI. Use a title that can appear as a standalone
changelog entry. Read the [PR title guide](../docs/git/pr-titles.md) before
writing it.

## Verify the base and branch

1. Confirm the GitHub repository and the requested base. Use `main` by default.
   Fetch the target branch and verify that the head branch starts from its
   history. Use an independent branch and keep unrelated commits out.
2. Review the complete PR diff and commit list against the remote base. Use
   `git diff origin/main...HEAD` and `git log origin/main..HEAD` for a PR
   targeting `main`. Substitute the verified remote and base if different.
   Keep secrets out of the branch, title, body, and evidence.
3. Confirm that the current branch is the intended head. Push it to the
   verified remote. Check for an existing open PR for this head and base
   before creating one. Reuse its URL if it already meets the request.

## Write the title and body

- Use `type(scope): description`. Choose the type by the primary change and
  the scope by the affected area. Start the description with a lowercase
  imperative verb in English. Apply ASD-STE100 vocabulary and writing rules.
  State what the reader can now do, what works again, or what changed for
  the reader.
- Add a **Summary** section that states the outcome and its purpose.
- Add an **Evidence** section with the checks actually run and their results.
  State when a relevant check was skipped and why. Remove sensitive details.
- Add a **Compatibility** section. If an existing interface or workflow
  breaks, use `type(scope)!: description` and include a
  `BREAKING CHANGE:` line in the body with the impact and migration steps.
  Otherwise, use a compatibility statement such as “No migration required.”

## Open the PR

1. Save the body to a temporary Markdown file. Run
   `gh pr create --repo "$repo" --base "$base" --head "$head" --title "$title" --body-file "$body_file"`
   with the verified repository, branches, title, and body file.
2. Verify the created PR's title, base, head, and open state with
   `gh pr view`. Always mention @paulopatto in a PR comment. Use
   `gh pr comment "$pr_url" --body '@paulopatto, please review this PR.'`
   and check for that mention before retrying a comment.
3. Return the PR URL and the evidence. Leave the PR open for review. Never
   merge it or enable auto-merge.
