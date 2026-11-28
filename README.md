# CodeBuddy 7 角色主从 Agent 协同配置包（刘备 + 六大专岗）

本目录是专为 **Tencent CodeBuddy (IDE / CLI)** 打造的完整“主从 Agent + Harness 质量门禁”开箱即用配置包，已针对 **Vue 3 前端 + JDK 17 Spring 微服务后端** 完成深度适配。

## 目录结构

```text
.
├── AGENTS.md                        # 主指挥官（刘备）调度总纲与 RACI 矩阵
├── README.md                        # 本使用说明
├── CHANGELOG.md                     # 变更履历
├── docs/                            # 研发文档资产（需求/设计/审查/测试/进度）
└── .codebuddy/
    ├── settings.json                # Hooks 配置（SessionStart 自动注入上下文）
    ├── MEMORY.md                    # 仓库级长期记忆与偏好
    ├── rules/                       # 分层工程规约（alwaysApply 全局注入）
    │   ├── 01-git-workflow.md       # [Always] 月度分支 dev_YYYYMM_A 与 Git 变动人类确认铁律
    │   ├── 02-quality-gates.md      # [Always] 质量门禁、SSOT 与 Exit Code 0 凭证要求
    │   ├── 03-repo-memory.md        # [Always] 仓库级记忆、SessionStart hook 与 append-only 铁律
    │   └── 04-tech-stack.md         # [Always] Vue 3 + JDK 17 Spring 微服务技术栈基线
    ├── hooks/                       # Hook 脚本
    │   └── session-start.sh         # SessionStart：自动注入 MEMORY/progress/CHANGELOG
    ├── agents/                      # 六大专岗独立 Subagent (mode: agentic)
    │   ├── zhugeliang-analyst.md    # 📜 诸葛亮：S1 需求分析与轻量 DDD 建模
    │   ├── zhouyu-architect.md      # 🏛️ 周瑜：S2 架构设计、SSOT 契约与微服务边界
    │   ├── guanyu-developer.md      # ⚔️ 关羽：S3/S4 编码实现、上游把关与单测自测
    │   ├── luxun-reviewer.md        # 🔍 陆逊：S5 只读权限隔离、反放水代码审查
    │   ├── zhaoyun-tester.md        # 🛡️ 赵云：S6 红队破坏性测试与全栈验收
    │   └── simayi-gatekeeper.md     # ⚖️ 司马懿：G1~G4 独立物理质量门禁官（一票否决）
    └── skills/                      # 32 个按需查阅的专业工程规范 Skill
```

---

## 快速启用提示

1. 若为全新项目目录，请先初始化 Git 仓库：
   ```bash
   git init
   ```
2. 在 CodeBuddy 中打开本项目根目录，**新建一个对话会话**即可自动加载全套 Rules、Subagents、Skills 与 Hooks（SessionStart 自动注入项目上下文）。
