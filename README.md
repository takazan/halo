# halo

エージェントに開発を任せるためのワークフロー。仕様（`docs/specs/`）をユーザーが承認し、計画と実装はエージェントが進める。

## 始め方

ユーザーと対話するセッションは seraph として起動する。

```sh
claude --agent seraph
```

各エージェントの役割は `.claude/agents/`、スペック・計画・ボード・スクリプトの配置は `.claude/rules/artifacts.md` を参照。

## 前提

- リポジトリのフォルダを Claude Code で信頼済みにしておく。エージェント定義のフック（`scripts/guard`）は信頼済みのフォルダでしか動かない。
- プルリクエストのマージは squash のみ。マージ時に head ブランチは自動で削除される（リポジトリ設定：`allow_squash_merge` のみ有効、`delete_branch_on_merge` 有効）。
- エージェントは main checkout に書かない。main checkout はユーザーのもの。
