---
name: ship-simple
description: Ship an explicitly requested change in a regular T3 chat with a draft PR, independent review, CI follow-up and automatic merge when permitted. Use when the user asks for Ship Simple by name. Skip questions and planning requests.
---

For questions or planning, just answer. Never start a T3 workflow.

1. **Implement.** Write the code, run focused tests and handle fixes directly in this project chat using its selected model and effort. Work on a feature branch, preserve unrelated edits and check the diff.
2. **Draft first.** Push the change and open or reuse its draft PR. Share the link. Request a fresh, read-only `delegate_task` review by Astra 6.3 Extra High (`codex`, `gpt-6.3-astra`, `reasoningEffort: xhigh`), even if you're using Astra yourself. Give it the request, PR and head SHA, and tell it to follow the `diff-review` skill. Paste its instructions from `../diff-review/SKILL.md` (relative to this skill's folder) into the brief so they apply even where it isn't installed. If the reviewer is unavailable, leave the PR in draft and report the block.
3. **Ready after review.** Verify findings, fix valid issues, retest and push. Every new head needs fresh review. Mark ready only when the reviewer returns `Verdict: pass` for the current head.
4. **Follow CI.** Use T3’s PR tools. If the repository runs automated code review through GitHub CI, wait for all jobs on the current head, including optional review jobs. While checks are pending, start `watch_pull_request` once and end the turn. On each wake, recheck the head, checks and feedback. Keep the existing watch while jobs remain pending.
5. **Address feedback.** When automated review finishes, even if it passes, read PR reviews, inline threads and conversation comments for code feedback. Address each outstanding finding. For valid issues or CI regressions, return to draft, inspect relevant logs, fix, test, push and repeat independent review and CI on the new head. Explain any finding you decline. Stop on an external blocker or repeated failure without progress.
6. **Verify readiness.** Once all CI jobs succeed, refresh the PR, reviews, inline threads and comments. Treat automated review as complete without a grace period. Address any remaining feedback as in step 5. If the head changed, repeat review and CI for the new head. Missing or unknown checks do not count as green.
7. **Merge automatically.** Honor any request to stop at the PR. Otherwise, merge this PR without another prompt once all of the following hold.

   - The PR is open, ready for review, targets the intended base and is mergeable under repository rules.
   - Independent review and all CI jobs passed for the current head.
   - All review comments are addressed, no unresolved threads or change requests remain, and all required approvals are in place.
   - If the repository requires a minimum number of approvals, the current head has at least that many qualifying approvals (including any required code-owner review). Check this on the PR itself, for example a review decision of `APPROVED` rather than `REVIEW_REQUIRED`. A "mergeable" state or passing checks do not prove it, because your account may be able to bypass the rule.

   While waiting for required reviews, follow the watch procedure in step 4. Use the repository's permitted merge method with the reviewed head SHA as a precondition. Never override protections. Never merge if the merge would only succeed by bypassing branch protection or a ruleset, even when GitHub would let your account do it without asking; report the missing approvals instead. If the head changes, repeat review and CI. Verify the merge on the PR before reporting success.

Report the PR, tests, actual CI outcome and verified merge status or blocker. Distinguish absent checks from passing checks. Stop watching at handoff. Do not deploy.
