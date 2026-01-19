---
description: 发布斑马移动端应用
---

# Release Command

执行斑马移动端应用的发布流程，参数为 "$ARGUMENTS"。

## 支持的参数

- `android` - 发布 Android 应用
- `ios` - 发布 iOS 应用
- `--version <version>` - 指定版本号
- `--channel <channel>` - 发布渠道 (alpha/beta/production)
- `--skip-tests` - 跳过测试（不推荐）

## 发布流程

1. **版本检查**: 验证版本号合规性
2. **测试执行**: 运行单元测试和集成测试
3. **构建产物**: 构建发布版本
4. **签名处理**: Android APK/AAB 签名，iOS 证书签名
5. **产物上传**: 上传到对应的应用商店或分发平台
6. **标签创建**: 创建 Git 版本标签

## 示例

```
/zebra-mobile:release android --version 1.2.0 --channel beta
/zebra-mobile:release ios --version 1.2.0 --channel production
```

## 注意事项

- 确保已配置正确的签名证书
- 发布前请确认 changelog 已更新
- production 渠道发布需要额外确认
