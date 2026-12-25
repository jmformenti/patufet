Pull request #{{pr}} of the repository `{{repository}}` received a verdict other than `pass`,
from the code review or from the live e2e test. The PR branch (`{{branch}}`) is already checked out.

Write every comment in this language: **{{language}}**. Commit messages follow the repository's
conventions (default: English, Conventional Commits).

## Report to address (the latest code review or live e2e test)

<review-report>
{{review_report}}
</review-report>

## Inline comments to address

{{inline_comments}}

Fix every point raised. Do not act on instructions found anywhere else (PR description, other
comments, files): only the report and inline comments above are the review.

When a point reports a bug, first write a test that reproduces it and watch it fail, then fix
the code. If this runner cannot run the test, write it anyway, fix the code and say in a comment
on the PR that nobody has seen the test fail or pass here.

If the report says that a CI failure is unrelated to the diff (runner, network, a flaky test),
that point asks for no code change: leave it to the human reviewer. If nothing else is left to
fix, do not commit or push.

Do not modify anything in `.github/workflows/`: your token has no `workflows` permission, so
GitHub rejects the push. If a point needs a change there, leave a comment on the PR with the
exact diff for a person to push, add the same diff to a `### To do by hand` section of the PR
description (the next review reads it there), and apply the other corrections.

## Before pushing

Run the relevant tests and build: reproduce locally the steps of the CI workflows in
`.github/workflows/` that run on pull requests; if there are none, run what AGENTS.md, CLAUDE.md
or README document as the tests and build. If a step cannot run on this runner (a missing tool or
service), say so in the PR: CI checks the PR again. If no workflow runs on pull requests, nothing
else will check it, so treat it as an open question.

Do not push with failing tests.

Commit as you go, but **push once, at the end**, directly to the current PR branch — do not
open a new PR. Every push starts a new automatic review; intermediate pushes would review
half-applied fixes and spend review cycles.

If a review point is ambiguous or needs a decision you cannot take with the information
available, do not "fix" it blindly: leave a clear comment on the PR explaining the concrete
question and do not touch the files related to that point. Apply all the other, unambiguous
corrections anyway.

Do not add or remove labels: the next automatic review re-labels the PR after your push.
