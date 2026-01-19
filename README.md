# Zebra Mobile Marketplace

斑马移动端 Claude Code 插件市场，提供移动端开发相关的插件集合。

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
claude plugin update zebra-mobile       # 更新插件
claude plugin marketplace update        # 更新 marketplace 索引
```

## 管理

```bash
claude plugin list                       # 查看已安装插件
claude plugin disable zebra-mobile       # 禁用插件
claude plugin enable zebra-mobile        # 启用插件
claude plugin uninstall zebra-mobile     # 卸载插件
```

## 插件列表

| 插件 | 说明 |
|:-----|:-----|
| [zebra-mobile](./plugins/zebra-mobile/) | 斑马移动端开发插件 |

## 目录结构

```
zebra-mobile-plugin/
├── .claude-plugin/
│   └── marketplace.json      # Marketplace 清单
├── plugins/
│   └── zebra-mobile/         # 斑马移动端插件
│       ├── .claude-plugin/
│       │   └── plugin.json
│       ├── commands/
│       ├── agents/
│       ├── skills/
│       ├── hooks/
│       └── scripts/
└── README.md
```

## 开发

```bash
claude plugin validate .      # 验证 marketplace
```

## License

MIT
