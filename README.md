# chinatou

一个用于团队协作开发的最小仓库模板，重点是让新人在第一天就能完成：

1. 拉取代码并理解目录结构。
2. 运行基础检查脚本。
3. 按规范提交第一个 PR。

## 快速开始

```bash
git clone <your-repo-url>
cd chinatou
make help
make ci
```

> 如果你的环境没有 `make`，也可以直接运行：`bash scripts/ci.sh`。

## 目录结构

```text
.
├── .github/
│   └── workflows/
│       └── ci.yml                # GitHub Actions CI
├── docs/
│   └── architecture.md           # 架构说明模板
├── scripts/
│   └── ci.sh                     # 本地/CI 共用基础检查脚本
├── src/
│   └── .gitkeep                  # 业务代码目录（占位）
├── tests/
│   └── .gitkeep                  # 测试目录（占位）
├── CONTRIBUTING.md               # 贡献规范
├── Makefile                      # 常用命令入口
└── README.md                     # 项目说明与 onboarding 入口
```

## 给新人的建议学习路径

- **Day 1**：阅读 `README.md` 与 `CONTRIBUTING.md`，运行 `make ci`。
- **Day 2**：阅读 `docs/architecture.md`，补全系统上下文与模块边界。
- **Day 3**：在 `src/` 新增一个最小功能并在 `tests/` 补一条测试。
- **Day 4**：提一个小 PR，完整走一遍 Code Review 流程。

## 常用命令

```bash
make help   # 查看命令
make ci     # 运行基础检查（CI 同款）
make lint   # 运行最小 lint 检查
make test   # 运行最小测试检查（模板默认占位）
```

## 下一步推荐

- 选定技术栈（例如 Python / Node.js / Go）后，补齐：
  - 依赖管理文件（如 `pyproject.toml` / `package.json` / `go.mod`）
  - 真正的 lint/test 命令
  - 模块级文档与示例
