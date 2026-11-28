# 更新日志 (CHANGELOG)

## [Unreleased]
- 初始化项目工程骨架，接入 CodeBuddy 7 角色主从 Agent 协同架构与 Vue 3 + JDK 17 Spring 微服务基线。
- 修复 agent frontmatter `tools` 工具名（改为 IDE 真实名）、消除铁律冗余存储（rules/ 为 SSOT）、强化 skill 加载为显式 `read_file` 路径。
- 引入 SessionStart hook（`.codebuddy/hooks/session-start.sh` + `settings.json`）自动注入会话上下文；强化 `progress.md` append-only 铁律，将自律机制升级为技术保障。
