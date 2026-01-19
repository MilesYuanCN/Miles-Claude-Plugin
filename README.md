# Zebra Mobile Marketplace

斑马移动端 Claude Code 插件市场，提供移动端开发相关的插件集合。

## 安装

```bash
# 添加 marketplace
claude plugin marketplace add git@gitlab-ee.zhenguanyu.com:mobdev/zebra-mobile-plugin.git

# 安装插件
claude plugin install dev-common      # 通用能力
claude plugin install dev-ios         # iOS 开发
claude plugin install dev-android     # Android 开发
claude plugin install dev-flutter     # Flutter 开发
claude plugin install dev-harmony     # 鸿蒙开发
claude plugin install dev-web         # Web 开发

# 安装到项目级别 (可选)
claude plugin install dev-common --scope project
```

## 更新

```bash
claude plugin update dev-common          # 更新单个插件
claude plugin update                     # 更新所有插件
claude plugin marketplace update         # 更新 marketplace 索引
```

## 管理

```bash
claude plugin list                       # 查看已安装插件
claude plugin disable dev-ios            # 禁用插件
claude plugin enable dev-ios             # 启用插件
claude plugin uninstall dev-ios          # 卸载插件
```

## 插件列表

| 插件 | 说明 | 状态 |
|:-----|:-----|:-----|
| [dev-common](./plugins/dev-common/) | 通用开发能力，公共工具和基础设施 | ✅ |
| [dev-ios](./plugins/dev-ios/) | iOS 原生开发插件 | 🚧 |
| [dev-android](./plugins/dev-android/) | Android 原生开发插件 | 🚧 |
| [dev-flutter](./plugins/dev-flutter/) | Flutter 跨平台开发插件 | 🚧 |
| [dev-harmony](./plugins/dev-harmony/) | 鸿蒙 HarmonyOS 开发插件 | 🚧 |
| [dev-web](./plugins/dev-web/) | Web 前后台开发插件 | 🚧 |

> ✅ 可用 | 🚧 开发中

## 目录结构

```
zebra-mobile-plugin/
├── .claude-plugin/
│   └── marketplace.json      # Marketplace 清单
├── plugins/
│   ├── dev-common/           # 通用开发能力
│   │   ├── .claude-plugin/
│   │   │   └── plugin.json
│   │   ├── commands/
│   │   ├── agents/
│   │   ├── skills/
│   │   ├── hooks/
│   │   └── scripts/
│   ├── dev-ios/              # iOS 开发插件
│   ├── dev-android/          # Android 开发插件
│   ├── dev-flutter/          # Flutter 开发插件
│   ├── dev-harmony/          # 鸿蒙开发插件
│   └── dev-web/              # Web 开发插件
└── README.md
```

## 开发

```bash
claude plugin validate .      # 验证 marketplace
```

## License

MIT
