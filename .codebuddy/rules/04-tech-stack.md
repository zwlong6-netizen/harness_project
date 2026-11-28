---
description: 项目技术栈基线与工程规范：Vue 3 + JDK 17 Spring Cloud/Boot 微服务
alwaysApply: true
---

# test3 技术栈基线与规范 (Tech Stack Baseline)

## 一、前端技术栈 (Vue 体系)
- **核心框架**：Vue 3 (Composition API / `<script setup>`) + Vite / Pinia / Vue Router
- **UI 组件库**：Element Plus / Ant Design Vue / Tailwind CSS (视项目选型)
- **网络与鉴权**：Axios 统一请求拦截封装，自动装配 `Authorization: Bearer <token>`
- **测试与验证**：Vitest / Jest，组件与工具函数具备自动化单元测试

## 二、后端技术栈 (JDK 17 + Spring 微服务体系)
- **运行环境**：**Java 17 (LTS)**，充分利用 Record、Text Blocks、Pattern Matching 等现代语法特性
- **微服务框架**：Spring Boot 3.x / Spring Cloud (Gateway, Nacos/Eureka, OpenFeign 等)
- **数据访问层**：MyBatis / MyBatis-Plus (遵循数据持久化规范，接口与 XML 分离)
- **分层规范 (DDD / Clean Architecture)**：
  - `controller` / `api`：RESTful 统一返回契约 `Result<T>`
  - `service` 接口与 `service.impl` 实现严格分离
  - `model` 划分：`DTO` (入参校验 `@Validated`)、`VO` (视图响应)、`DO/Entity` (数据库持久化)、`Domain` (领域对象)
- **安全与微服务通信**：
  - JWT / Spring Security 统一鉴权拦截
  - OpenFeign 跨服务调用必须配置 Fallback / Sentinel 容灾降级熔断

## 三、构建与自动化测试验证命令
- **前端检查与测试**：
  - 单元测试：`npm run test` 或 `pnpm test`（如 Vitest / Jest，Exit Code 必须为 0）
  - 构建与类型检查：`npm run build`（确保 Vite 打包与 TS/组件编译零报错）
- **后端微服务构建与单测（JDK 17）**：
  - 单模块快速验证：`mvn test -pl <变更模块> -am`
  - 全量回归验收：`mvn clean test`（Exit Code 必须为 0）
