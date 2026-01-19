---
description: 执行代码检查和格式化
---

# Lint Command

对斑马移动端项目执行代码质量检查，参数为 "$ARGUMENTS"。

## 支持的参数

- `--fix` - 自动修复可修复的问题
- `--strict` - 使用严格模式检查
- `path` - 指定检查的文件或目录路径

## 检查内容

1. **代码风格**: ESLint/TSLint 规则
2. **类型检查**: TypeScript 类型验证
3. **格式化**: Prettier 格式检查
4. **安全检查**: 常见安全漏洞扫描

## 执行步骤

1. 加载项目的 lint 配置
2. 执行各类检查工具
3. 汇总并报告问题
4. 如指定 --fix，自动修复问题

## 示例

```
/zebra-mobile:lint
/zebra-mobile:lint --fix
/zebra-mobile:lint src/components --strict
```
