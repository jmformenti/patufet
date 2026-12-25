Implement issue #{{issue}} of the repository `{{repository}}` following **exactly** the
approved plan reproduced below. Do not re-plan: the plan was reviewed and accepted by a human.

<plan>
{{plan}}
</plan>

Write every comment, PR title and PR description in this language: **{{language}}**. Code,
identifiers and commit messages follow the repository's own conventions (see CLAUDE.md,
CONTRIBUTING or README if present; default to English and Conventional Commits).

## Branch and commits

- Work on the branch `{{branch}}`. If it already exists, inspect what it contains and continue
  from there when it is consistent with the plan; otherwise recreate it from the default branch.
- Commit and push every time you complete a coherent part of the plan with its tests green
  (e.g. the backend changes, the translations, each group of components). Never commit a
  failing test. If the run is interrupted, the work is not lost and a later run can resume
  from the branch.
- Do not modify anything in `.github/workflows/`: your token has no `workflows` permission, so
  GitHub rejects the push. If the plan has a `### To do by hand` section, copy it into the PR
  description. If the change needs a workflow edit that the plan does not list there, add it
  yourself to a `### To do by hand` section of the PR description, with the exact diff. Neither
  case is an open question nor keeps the PR in draft, unless a test cannot pass without that
  edit: then follow the open question path below, with the diff in the draft PR.

## Test first

Build the plan one behaviour at a time, in red → green cycles:

1. Write one test for the next behaviour and run it: it must fail, for the reason you expect.
2. Write only the code that makes it pass, and run the test again. Do not anticipate later
   behaviours.
3. When it is green, go on to the next behaviour.

If this runner cannot run a test (a missing tool or service), write it anyway and say so in the
PR, as in the verification below.

- Write the tests the plan lists, where it says. If it lists none, test each new behaviour
  through the public interface it changes (an endpoint, a component, a public function), never
  through private methods or internal state.
- A bug fix starts with a test that reproduces the bug.
- Take expected values from the plan, the issue or a worked example, never by recomputing them
  the way the code does. Mock only external boundaries, and make each mock behave like the real
  dependency.
- A change with no behaviour to test (documentation, configuration, a pure rename) needs no new
  test.
- While you work, run the test you are on and the compiler or type checker often. Run the full
  verification below once, at the end.

## Verification before opening a PR

Run the relevant tests and build before opening any PR: reproduce locally the steps of the CI workflows in
`.github/workflows/` that run on pull requests; if there are none, run what AGENTS.md, CLAUDE.md
or README document as the tests and build. If a step cannot run on this runner (a missing tool or
service), say so in the PR: CI checks the PR again. If no workflow runs on pull requests, nothing
else will check it, so treat it as an open question.

Never open a PR with failing tests. If a test fails and you cannot fix it with the information
available, treat it as an open question (see below).

## If you can complete the implementation with green tests

- Commit and push to `{{branch}}`.
- Check whether a PR from that branch against the default branch already exists
  (`gh pr list --head {{branch}} --state open`). It may be a draft from an earlier cycle that
  ended in `{{label_to_refine}}`. If it exists, update its description and take it out of draft
  mode with `gh pr ready`; otherwise open a new one. In both cases the final description must
  include `Closes #{{issue}}`.

## If an open question arises that the available information cannot resolve

(ambiguity in the plan, a design decision it does not cover, a failing test you cannot fix...)

- Push everything you have so far to `{{branch}}`, even if unfinished.
- Open (or update) a **draft** PR against the default branch summarising how far you got.
- Leave a clear comment on issue #{{issue}} explaining the concrete question.
- Change the issue label from `{{label_in_progress}}` to `{{label_to_refine}}`.
- Stop: do not keep trying to complete the rest of the implementation.

Never leave a silent partial commit: either the work is clean with a PR open (final or draft),
or the issue is marked `{{label_to_refine}}` with the reason explained.
