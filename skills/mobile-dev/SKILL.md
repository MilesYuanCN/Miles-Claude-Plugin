---
name: mobile-dev
description: 斑马移动端开发能力。用于移动端应用开发、组件编写、状态管理、平台适配等任务。
---

# 斑马移动端开发技能

本技能提供斑马移动端应用开发的专业知识和最佳实践指导。

## 适用场景

- 编写移动端 UI 组件
- 实现业务逻辑
- 处理平台差异
- 状态管理设计
- 网络请求封装
- 本地存储方案

## 技术栈

### React Native
- 组件开发规范
- Hooks 使用最佳实践
- 导航方案 (React Navigation)
- 状态管理 (Redux / MobX / Zustand)
- 样式方案 (StyleSheet / Styled Components)

### Flutter
- Widget 设计模式
- 状态管理 (Provider / Riverpod / Bloc)
- 路由管理
- 平台通道 (Platform Channels)

### 原生开发
- Android (Kotlin/Java)
- iOS (Swift/Objective-C)
- 混合开发桥接

## 开发规范

### 目录结构
```
src/
├── components/     # 通用组件
├── screens/        # 页面组件
├── hooks/          # 自定义 Hooks
├── services/       # 服务层
├── stores/         # 状态管理
├── utils/          # 工具函数
├── constants/      # 常量定义
└── types/          # 类型定义
```

### 命名规范
- 组件: PascalCase (e.g., `UserProfile`)
- 文件: kebab-case (e.g., `user-profile.tsx`)
- 函数: camelCase (e.g., `getUserInfo`)
- 常量: SCREAMING_SNAKE_CASE (e.g., `MAX_RETRY_COUNT`)

### 代码质量
- 优先使用 TypeScript
- 编写单元测试
- 保持组件职责单一
- 合理拆分大组件
- 避免过度抽象

## 性能最佳实践

1. 使用 `memo`/`useMemo`/`useCallback` 优化渲染
2. 列表使用虚拟化 (FlatList / ListView.builder)
3. 图片使用适当的缓存策略
4. 避免在渲染周期内进行复杂计算
5. 合理使用懒加载
