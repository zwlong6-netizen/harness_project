---
description: 仓库级长期记忆、用户纠偏沉淀与规则自维护协议
alwaysApply: true
---

# 记忆与规则自维护协议

1. **会话启动必读**：
   - 主指挥官（刘备）每次新会话启动时，优先读取 `.codebuddy/MEMORY.md`、`docs/status/progress.md` 与 `CHANGELOG.md` 获取完整上下文。
2. **自动触发沉淀（Auto-Memory）**：
   - 一旦用户在对话中说出**“记住 xxx”**、**“以后都按 xxx 来”**、**“写进规则/记忆”**或**纠正了 Agent 的做法**，主指挥官必须立即分类落盘：
     - **用户偏好 / 踩坑教训 / 临时约定** ➔ 追加写入 `.codebuddy/MEMORY.md`（标注日期）；
     - **硬性流程 / 技术规范 / 角色边界** ➔ 更新或新增 `.codebuddy/rules/` 下对应文件（或 `AGENTS.md`）；
     - **阶段进度 / 门禁结论** ➔ 按 append-only YAML 追加写入 `docs/status/progress.md`。
3. **落盘后反馈**：
   - 写入完成后，向用户明确告知已更新的文件路径与摘要；若改动了 `.codebuddy/rules/` 或 `agents/`，提醒用户“新开对话将全量生效”，并按 Git 铁律请示是否提交。
