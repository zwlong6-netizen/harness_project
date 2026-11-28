# 项目长期记忆与经验库（Repo-level Memory）

本文件用于沉淀项目研发过程中的**用户偏好、历史踩坑教训、架构微调约定**，由主指挥官（刘备）在用户要求“记住”或发生纠偏时自动追加维护。

---

## 一、核心工程红线（已固化）
1. **[Git 月度分支与人类确认铁律]**（权威真源：`.codebuddy/rules/01-git-workflow.md`）：
   - 月度开发大分支 `dev_YYYYMM_A`；核心分支写操作须用户授权；临时沙箱分支 `tmp/*` 可自主创建销毁但严禁推远程。完整规则详见 rules/01。
2. **[技术栈基线]**（权威真源：`.codebuddy/rules/04-tech-stack.md`）：
   - 前端 Vue 3 + Vite + Pinia + Axios；后端 JDK 17 + Spring Cloud 微服务 + MyBatis（禁 JPA）。完整规范详见 rules/04。

---

## 二、用户偏好与项目约定（自动追加区）
*(当用户在对话中说出“记住xxx”、“以后都按xxx来”时，刘备自动在此追加条目，标注日期与内容)*

- **[2026-11-28] agent frontmatter `tools` 工具命名铁律**：必须使用 CodeBuddy IDE 真实工具名（`read_file` / `search_file` / `search_content` / `write_to_file` / `replace_in_file` / `execute_command` / `list_dir` / `delete_file`），严禁使用 `file_search` / `write_file` / `edit_file` / `run_command` 等简写别名——官方文档明确：别名仅适用于权限规则，`tools` 白名单只按真实名匹配，用别名会导致工具不被识别。subagent 无 `use_skill` 工具，加载 skill 靠 `read_file` 读取 `.codebuddy/skills/<name>/SKILL.md`。
- **[2026-11-28] 铁律去冗余约定**：Git 铁律以 `rules/01`、技术栈以 `rules/04` 为唯一权威源；`AGENTS.md` / `MEMORY.md` 只保留引用式摘要 + "详见 rules/xx"，不再重复字面正文，避免真源漂移。
- **[2026-11-28] 协作模式约定**：subagent 间不启用 team mode 直接通信（`send_message`），统一由 Master（刘备）中转调度——subagent 同步返回结论后由 Master 解读并派下一棒。所有阶段交接、Reject 回退、复核请求均经 Master，保持调度链路清晰可控。
- **[2026-11-28] 会话启动上下文自动注入（已硬化）**：通过 `.codebuddy/hooks/session-start.sh` + `.codebuddy/settings.json` 的 SessionStart hook，每次新会话自动注入 MEMORY/progress/CHANGELOG 到上下文（stdout 注入机制），不再依赖 Master 自觉读取。`progress.md` 为 append-only，严禁 `write_to_file` 覆盖，只能 `replace_in_file` 追加 event 项。
