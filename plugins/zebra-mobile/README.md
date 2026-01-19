# Zebra Mobile Plugin

斑马移动端开发 Claude Code 插件。

## Commands

| 命令 | 说明 |
|:-----|:-----|
| `/zebra-mobile:build` | 构建移动端应用 |
| `/zebra-mobile:run` | 运行应用 |
| `/zebra-mobile:lint` | 代码检查 |
| `/zebra-mobile:release` | 发布应用 |

## Agents

- **code-reviewer**: 代码审查专家
- **performance-analyzer**: 性能分析专家

## Skills

- **mobile-dev**: 移动端开发能力 (React Native / Flutter / Native)

## 使用示例

```bash
/zebra-mobile:build android debug
/zebra-mobile:run ios --simulator
/zebra-mobile:lint --fix
/zebra-mobile:release android --version 1.0.0 --channel beta
```
