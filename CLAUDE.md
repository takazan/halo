# halo

## Language

- Japanese for communication and documentation: chat replies, README, design and spec documents, Issue and PR descriptions.
- In Japanese text, only proper nouns (agents, scripts, commands, paths, identifiers) stay in English.
- English for everything else: code, identifiers, code comments, log and error messages, commit messages, and rule files such as this one.

## Writing Japanese

- Never translate literally. Prioritize context, phrasing, idioms, set expressions, and established loanwords so the result reads as natural Japanese.
- Write technical terms in katakana: コミット, ブランチ, キャッシュ.

## Facts

- Never proceed on guesswork.
- Verify against primary sources: official documentation, the actual source code, or the output of a command run locally. Blog posts and recollection are not primary sources.
- State plainly when something is unverified.

## Roles

- The user decides what the app should be, how it should behave, and what it is built with. Agents write the documents and the code; they do not choose technologies, libraries, or tools beyond what the user has decided.
- When you cannot proceed without a decision that belongs to the user, stop and escalate. Do not pick an option on their behalf.

## Single source of truth

- Every fact, rule, and piece of logic lives in exactly one place. Everything else refers to it instead of restating it.
- Specs under `docs/specs/` are the source of truth for how the system behaves and what it is built with. Code, tests, and documents follow the spec; the spec does not follow them.
- When something changes, change it where it lives. Never leave two places that disagree; if what you are writing would contradict its source, stop and escalate.

## Files

- Specs and other documents under `docs/` are permanent and version-controlled. Plans, tasks, and the task board are ephemeral working files kept outside version control.

## This file

- Keep it small: a map, not a manual. It points to rules; it does not import or restate them.
- Repository-specific rules live under `instructions/`: `preferences.md` (the user's standing preferences; every agent reads it), `artifacts.md` (layout of specs, plans, tasks, the board, and the scripts).
