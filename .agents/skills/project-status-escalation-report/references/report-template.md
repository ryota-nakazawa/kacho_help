# Report Template

Use this structure for the final response.

```markdown
## Project
<project name>

## 日本語サマリ
- 現状:
- 進捗:
- リスク・懸念:
- 次のアクション:
- 確信度:

## English Summary
- Status:
- Progress:
- Risks / Concerns:
- Next Actions:
- Confidence:

## エスカレーション判定
- シビリティ: `normal|warning|critical`
- エスカレーション要否: `yes|no|soon`
- 判断シグナル:
- 判定理由:
- 上司への依頼:

## Evidence
- [path](absolute/path):line - short note
- [path](absolute/path):line - short note
```

## Guidance

- Keep the report concise.
- Use parallel meaning across Japanese and English sections.
- Use `エスカレーション要否: no` for `normal`, `soon` for most `warning`, and `yes` for `critical` unless the evidence strongly supports another choice.
- Mention low confidence explicitly when the project has too little current evidence.
