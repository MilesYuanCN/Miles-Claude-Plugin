---
description: Perform a thorough code review for iOS changes with multi-layer checklist.
argument-hint: [mr-url | diff-range]
allowed-tools: Read, Grep, Bash(git:*, swiftlint:*)
---

# Code Review

## Overview

对 iOS 代码变更进行系统化的代码审查。支持两种模式：
- **本地模式**：审查未提交的本地变更或指定 commit 范围
- **GitLab MR 模式**：审查 MR 变更

## 输入模式

开始前，确认审查范围：
- **GitLab MR 模式**：提供 MR 链接
- **本地模式**：`git diff HEAD`（未提交）、`git diff main...HEAD`（vs main）、`git diff <from>..<to>`

### 模式 1: 本地 Diff

```bash
git diff HEAD              # 未 commit 的变更
git diff main...HEAD       # vs main 分支
git diff <from>..<to>      # 指定 commit 范围
```

### 模式 2: GitLab MR

从 URL 解析 `project_path` 和 `merge_request_iid`，使用 `get_merge_request_diffs` 获取变更。

## Pod 组件审查说明

Pod 组件有独立的开发和审查流程：

| 阶段 | 目录/位置 | 说明 |
|------|----------|------|
| 本地开发 | `Developing-Pods/<组件名>/` | 通过 `mtool pull` 拉取到本地进行开发 |
| 代码提交 | 组件独立仓库 | 每个 Pod 有独立的 Git 仓库和 MR 流程 |
| 上下文参考 | `Pods/<组件名>/` | MR 审查时，可读取主工程 Pods 目录下的源码获取上下文 |

**MR 模式审查 Pod 组件时**：
- MR diff 来自组件的独立仓库
- 如需理解调用关系或影响范围，可读取主工程 `Pods/` 目录下对应组件的完整源码
- 注意：`Pods/` 目录是只读的，仅用于参考，不可直接修改

**⚠️ 版本一致性检查**：
- 若 MR 代码与本地 `Pods/` 目录下的源码差异较大，应询问用户：
  - "检测到 MR 变更与本地 Pods 源码存在较大差异，是否存在 review 分支与本地依赖版本不一致的情况？"
- 可能的原因：本地 Podfile.lock 未更新、MR 基于不同的基准分支等

## 审查步骤

1. **理解变更**：阅读描述/commit message，识别影响的模块
2. **验证正确性**：预期行为、边界条件、异常处理
3. **评估质量**：职责单一、命名清晰、无重复/死代码
4. **审查安全**：输入验证、敏感信息保护、模块边界

## Checklist 执行规则

**必须遵守**：
1. **逐条检查**：每个项目独立验证，禁止跳过
2. **显式标记**：
   - ✅ 通过 | ❌ 未通过 | ⏭️ 不适用（需说明） | ❓ 待人工确认
3. **证据驱动**：结论必须附带文件/行号/代码片段

## 多层 Checklist

### 通用层：代码规范

| 检查项 | 状态 |
|--------|------|
| 预期行为正常工作，符合需求 | |
| 边界条件处理得当 | |
| 错误处理恰当且信息明确 | |
| 代码结构清晰、易于维护 | |
| 无不必要的重复或死代码 | |
| 未引入明显的安全漏洞 | |
| 输入已验证、敏感数据处理正确 | |

### 项目层：ZBE 规范

#### Swift（仅本地模式执行 SwiftLint）

| 检查项 | 状态 |
|--------|------|
| SwiftLint 通过（本地模式运行 `swiftlint lint`，MR 模式跳过） | |
| Cyclomatic complexity ≤ 10 | |
| 使用 `guard` 提前返回，避免嵌套过深 | |
| 闭包中正确使用 `[weak self]` | |
| ID 字段使用 `Int64` 类型 | |

#### Objective-C

| 检查项 | 状态 |
|--------|------|
| 类名使用 `ZBE` 或 `BZ` 前缀 | |
| Category 方法使用 `zbe_` 前缀 | |
| 使用安全方法：`zbe_addObject:`、`zbe_objectAtIndex:` 等 | |
| 禁止 `NSLog`，使用 `debugLog` 或 `ZBELOGINFO` | |
| Block 中使用 `@weakify/@strongify` | |

#### 模块边界

| 检查项 | 状态 |
|--------|------|
| 业务模块间通过 ModuleInterface 通信 | |
| 未直接 import 其他业务模块的头文件 | |
| 新增文件已勾选所有 target | |

#### 资源与配置

| 检查项 | 状态 |
|--------|------|
| 图片文件大小 ≤ 50KB | |
| 未修改证书或 Provisioning Profile | |
| Podfile.lock 的 CocoaPods 版本与团队一致 | |

### 变更层：OpenSpec 关联（如有）

| 检查项 | 状态 |
|--------|------|
| 代码变更覆盖了 spec 中定义的 scenarios | |
| Impact 范围与 proposal.md 描述一致 | |
| 未引入 proposal 范围外的变更 | |

## 工具调用策略

| 工具 | 本地模式 | MR 模式 |
|------|---------|---------|
| SwiftLint | ✅ 执行 | ⏭️ 跳过（CI 执行） |
| ios-lint 静态规则 | ✅ 执行 | ⏭️ 跳过（CI 执行） |
| 语义分析（模块边界、命名等） | ✅ 执行 | ✅ 执行 |

**本地模式工具命令**：
```bash
swiftlint lint --config .swiftlint.yml --path <changed_files>
```

## 输出文件

审查完成后，将结果写入：`tmp/code-review-<YYYYMMDD-HHMMSS>.md`

```markdown
# Code Review Report

**时间**: YYYY-MM-DD HH:MM
**模式**: 本地模式 / MR 模式  
**范围**: <diff 范围或 MR 链接>

---

## 📋 Checklist 检查状态

### 通用层

| 检查项 | 状态 | 证据/说明 |
|--------|------|----------|
| 预期行为正常工作 | ✅ | 验证了主路径 |
| 边界条件处理 | ⏭️ | 无边界相关变更 |
| ... | ... | ... |

### 项目层
（同上格式）

---

## 🔴 Errors (必须修复)

1. **[模块边界]** `XXX.m:42`
   - 问题：直接依赖业务模块
   - 建议：通过 ModuleInterface 调用

## 🟡 Warnings (建议修复)

1. **[命名规范]** `YYY.swift:12`
   - 问题：单字符变量名
   - 建议：使用描述性名称

## ❓ 待人工确认

- [ ] Model 字段变更：检查数据迁移需求
- [ ] 新增文件：确认已勾选所有 target

## 👥 Suggested Reviewers

暂未实现，此处输出【暂未实现】即可。
```
