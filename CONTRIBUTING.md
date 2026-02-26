# Contributing Guide

欢迎贡献！本仓库目前是 onboarding 模板，目标是保持简单、可运行、可协作。

## 开发流程

1. 从最新主分支切出功能分支：
   - `feat/<short-description>`
   - `fix/<short-description>`
   - `docs/<short-description>`
2. 本地完成开发并运行：`make ci`
3. 提交代码并发起 PR。
4. 至少 1 位同学 Review 通过后再合并。

## Commit 规范（建议）

推荐使用 Conventional Commits：

- `feat:` 新功能
- `fix:` 修复
- `docs:` 文档
- `refactor:` 重构
- `test:` 测试
- `chore:` 杂项

示例：

```text
feat: add initial user profile service skeleton
docs: add onboarding architecture template
```

## Pull Request 检查清单

- [ ] 变更描述清晰，包含背景与目的。
- [ ] 本地已执行 `make ci` 并通过。
- [ ] 如涉及架构变更，已更新 `docs/architecture.md`。
- [ ] 如涉及行为变更，已补充测试（在具备真实测试框架后）。

## Code Review 关注点

- 是否清晰表达意图（命名、注释、文档）
- 是否引入不必要复杂度
- 是否有可测试性与可维护性
- 是否影响兼容性与部署安全
