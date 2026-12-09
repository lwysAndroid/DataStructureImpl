---
name: commit
description: Review, stage, and commit git changes following this repository's conventions. Use whenever the user invokes /commit or asks to commit changes, even with a short prompt like "commit".
---

# Commit Changes

Follow this checklist whenever creating a git commit in this repository.

## Steps

1. **Inspect changes and recent history**
   - Run `git status -u`, `git diff`, `git diff --cached`, and `git log -n 5 --oneline`.
   - If there are no changes to commit, inform the user and stop.

2. **Check for protected or unwanted files**
   - Never stage or commit secrets, local configs, or generated/IDE directories (`local.properties`, `google-services.json`, `*.jks`, `*.keystore`, `.gradle/`, `build/`, `app/build/`, `.kotlin/`, `.idea/`).
   - If unrelated untracked/modified files exist alongside the user's task, confirm which files belong in the commit before staging.

3. **Run unit tests when code or build config changed**
   - If `.kt`, `.kts`, `.xml`, or Gradle/version-catalog files changed, run `./gradlew testDebugUnitTest` and verify it passes before committing.
   - Documentation-only or agent-config-only changes (`.md`, `.claude/`, `.agents/`) do not require running Gradle tests unless requested.

4. **Draft the commit message**
   - Match the repository's `git log` style: concise, capitalized **imperative-mood** subject line (e.g., `Add ...`, `Update ...`, `Fix ...`, `Remove ...`), no trailing period, and no `feat:`/`fix:` prefix unless the user asks for one.
   - Include a concise bulleted body (`git commit -m "<subject>" -m "<bullets>"`) when changes span multiple files or topics.

5. **Stage, commit, and verify**
   - Stage the intended files with `git add` (or keep existing staged files if the user asked to commit only staged changes).
   - Commit with `git commit` (do **not** amend previous commits and do **not** run `git push` unless explicitly requested).
   - Run `git status -u` and `git log -n 1 --stat` to verify the commit hash, included files, and working tree state, then report the result concisely.
