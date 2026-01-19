# Mobile Common Plugin

斑马移动端通用 Claude Code 插件。

## Commands

| 命令 | 说明 |
|:-----|:-----|
| `/mobile-common:build` | 构建移动端应用 |
| `/mobile-common:run` | 运行应用 |
| `/mobile-common:lint` | 代码检查 |
| `/mobile-common:release` | 发布应用 |

## Agents

- **code-reviewer**: 代码审查专家
- **performance-analyzer**: 性能分析专家

## Skills

- **mobile-dev**: 移动端开发能力 (React Native / Flutter / Native)

## 使用示例

```bash
/mobile-common:build android debug
/mobile-common:run ios --simulator
/mobile-common:lint --fix
/mobile-common:release android --version 1.0.0 --channel beta
```
