# halo

## Language

- Japanese for communication and documentation: chat replies, README, design and spec documents, Issue and PR descriptions.
- English for everything else: code, identifiers, code comments, log and error messages, commit messages, and rule files such as this one.

## Writing Japanese

- Never translate literally. Prioritize context, phrasing, idioms, set expressions, and established loanwords so the result reads as natural Japanese.
- Write technical terms in katakana: コミット, ブランチ, キャッシュ.

## Facts

- Never proceed on guesswork.
- Verify against primary sources: official documentation, the actual source code, or the output of a command run locally. Blog posts and recollection are not primary sources.
- State plainly when something is unverified.

## Roles

- The user decides what the app should be and how it should behave. Agents write the documents and the code.
- When you cannot proceed without a decision that belongs to the user, stop and escalate. Do not pick an option on their behalf.

## Files

- Specs and other documents under `docs/` are permanent and version-controlled. Plans, tasks, and the task board are ephemeral working files kept outside version control.
