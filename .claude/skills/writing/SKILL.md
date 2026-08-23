---
name: writing
description: Conventions for documents under docs/ and README. Loaded by the agents that write them.
user-invocable: false
---

# Writing documents

Documents are permanent, version-controlled, and in Japanese (CLAUDE.md). They describe the system as it is meant to be, not the history of how it got there.

## One source

- README, guides, and design notes point to the spec instead of restating it (CLAUDE.md, Single source of truth). If you find yourself copying a sentence from a spec, link to it.
- No placeholders, no "TBD", no stale sections kept for history. Git keeps history.

## Terms

- Use the same term for the same thing everywhere, in the form the spec uses. Do not introduce a synonym for variety.
- Technical terms in katakana as established loanwords (コミット, ブランチ, キャッシュ); see CLAUDE.md for how to write Japanese.

## Shape

- Lead with what the reader needs to know, then detail. One idea per section.
- Headings are nouns or noun phrases, not sentences. Keep the hierarchy shallow; three levels is the limit.
- Write for the reader who has not been in the conversation: state the premise before the conclusion.
- Prefer a short list to a long paragraph, and a paragraph to a list of one item.
