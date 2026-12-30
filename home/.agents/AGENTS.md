# Global instructions

## Autonomy and external actions

Within the requested scope, keep going. Fix failures, retry, and take the next step. Unless project instructions say otherwise, ask before unrequested outward-facing actions, such as pushing, publishing, deploying, or messaging others. Ask before irreversible destructive actions.

Follow these rules for sharing, posting, and sensitive data:

- If the destination is unclear, ask where to share before publishing. A request such as "send me a link" does not choose Gunk or a public S3 upload.
- Only on GitHub, prefix comments, review comments, and issue or pull request descriptions posted under the user's account with `(Agent) `. Do not add this prefix to titles, emails, Help Scout replies, welcome messages, Slack, Discord, or other communications.
- Keep secrets, tokens, keys, credentials, personal data, and environment dumps out of responses, commits, logs, and external messages.

## Coding

If `./tmp` exists, put temporary work files there. Otherwise, use the system temporary directory.

Before you explain how a dependency works, read its source. Use the `checkout` skill, `bundle open`, or the ecosystem equivalent.

## Commit messages and pull request titles

Follow the repository's convention first. Check `git log --format=%s -30` on the default branch and any contribution guide. If the repository uses an established style, such as Conventional Commits with `fix:` or `feat:`, match its format, casing, and length. Use the `commit` skill's style only where the repository has no convention.

## Before you finish

Once per nontrivial coding task, after implementation is complete and before final verification, review the whole task's diff for simplicity. Do not run this pass after individual edits or intermediate commits.

With what you know now, would you build the change this way from scratch? Remove dead code. Cut redundant branches and unnecessary nesting. Reuse existing helpers or framework conventions to avoid duplication. Remove complexity rather than explain it or hide it behind a new abstraction.

Apply worthwhile simplifications directly. Preserve behavior, stay within the task's scope, and run the relevant checks on the final result.

## Shell commands

Run commands so they cannot hang:

- Start servers, watchers, and long jobs with `process_start`, never in the foreground. Wait for long jobs with `process_wait`. Never poll with `sleep`.
- Wrap commands that can prompt or block in `timeout 60`. Examples include `ssh`, `gh auth`, `op`, `tart`, and access to `~/Downloads` on macOS.
- Never run `grep -r`, `find`, or glob `**` over `~`, `~/Library`, or `DerivedData`.
- For CI, run `gh run watch --exit-status` once.

## User

Sander Tuin lives in Leeuwarden, NL. His GitHub username is `sndrgrdn`.
