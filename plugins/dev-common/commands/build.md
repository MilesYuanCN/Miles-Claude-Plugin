---
description: 构建斑马移动端应用
---

# Build Command

根据 "$ARGUMENTS" 参数执行斑马移动端应用的构建任务。

## 支持的参数

- `android` - 构建 Android 应用
- `ios` - 构建 iOS 应用
- `all` - 同时构建 Android 和 iOS
- `debug` - 构建调试版本（默认）
- `release` - 构建发布版本

## 执行步骤

1. 检查当前项目是否为斑马移动端项目
2. 验证依赖是否已安装
3. 根据平台参数执行对应的构建命令
4. 报告构建结果和产物位置

## 示例

```
/zebra-mobile:build android debug
/zebra-mobile:build ios release
/zebra-mobile:build all
```
