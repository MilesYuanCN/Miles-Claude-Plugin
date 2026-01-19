# Zebra Mobile Plugin

斑马移动端 Claude Code 插件，为移动端开发提供专业的命令、代理和技能支持。

## 安装

```bash
# 添加 marketplace
claude plugin marketplace add https://gitlab-ee.zhenguanyu.com/mobdev/zebra-mobile-plugin.git

# 安装插件
claude plugin install zebra-mobile

# 安装到项目级别 (可选)
claude plugin install zebra-mobile --scope project
```

## 更新

```bash
# 更新插件到最新版本
claude plugin update zebra-mobile

# 更新 marketplace 索引
claude plugin marketplace update
```

## 管理

```bash
claude plugin list              # 查看已安装插件
claude plugin disable zebra-mobile   # 禁用插件
claude plugin enable zebra-mobile    # 启用插件
claude plugin uninstall zebra-mobile # 卸载插件
```

## 功能特性

### Commands (命令)

| 命令 | 说明 |
|:-----|:-----|
| `/zebra-mobile:build` | 构建移动端应用 |
| `/zebra-mobile:run` | 运行应用到模拟器或真机 |
| `/zebra-mobile:lint` | 执行代码检查和格式化 |
| `/zebra-mobile:release` | 发布应用 |

### Agents (代理)

- **code-reviewer**: 代码审查专家，专注于移动端最佳实践
- **performance-analyzer**: 性能分析专家，识别和优化性能问题

### Skills (技能)

- **mobile-dev**: 移动端开发能力，涵盖 React Native、Flutter 和原生开发

### Hooks (钩子)

- 文件保存后自动格式化代码
- 执行命令前的安全检查提示

## 使用示例

```bash
# 构建 Android 调试版
/zebra-mobile:build android debug

# 在 iOS 模拟器上运行
/zebra-mobile:run ios --simulator

# 检查代码并自动修复
/zebra-mobile:lint --fix

# 发布 Android beta 版本
/zebra-mobile:release android --version 1.0.0 --channel beta
```

## 目录结构

```
zebra-mobile-plugin/
├── .claude-plugin/
│   └── plugin.json
├── commands/
│   ├── build.md
│   ├── run.md
│   ├── lint.md
│   └── release.md
├── agents/
│   ├── code-reviewer.md
│   └── performance-analyzer.md
├── skills/
│   └── mobile-dev/
│       └── SKILL.md
├── hooks/
│   └── hooks.json
├── scripts/
│   └── format.sh
└── README.md
```

## 配置要求

- Claude Code CLI
- Node.js 18+
- 对应平台的开发环境 (Android Studio / Xcode)

## 开发

```bash
claude --plugin-dir .         # 本地测试
claude plugin validate .      # 验证插件
```

## License

MIT
