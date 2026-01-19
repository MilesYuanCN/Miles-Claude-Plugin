---
description: 运行斑马移动端应用
---

# Run Command

根据 "$ARGUMENTS" 参数在模拟器或真机上运行斑马移动端应用。

## 支持的参数

- `android` - 在 Android 模拟器或设备上运行
- `ios` - 在 iOS 模拟器或设备上运行
- `--device` - 指定目标设备
- `--simulator` - 使用模拟器（默认）

## 执行步骤

1. 检查项目配置
2. 检测可用的设备或模拟器
3. 如有必要，先执行构建
4. 启动应用并显示运行日志

## 示例

```
/zebra-mobile:run android
/zebra-mobile:run ios --device
/zebra-mobile:run android --simulator
```
