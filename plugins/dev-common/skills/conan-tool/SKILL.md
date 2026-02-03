---
name: kconan-tool
description: 使用 conanTool CLI 进行斑马客户端排查。用于用户提到"获取验证码"、"查询用户信息"、"日志回捞"、"下载用户日志"、"查看用户日志"、"验证 App Store 收据"，或需要排查用户问题、获取用户数据、回捞日志时。
---

# Conan Tool (conanTool) 技能

本技能提供斑马客户端 CLI 排查工具的使用能力，通过 conanTool 命令行工具执行各种排查任务。

## 工具安装

### 安装（使用 uv tool）

```bash
uv tool install git+ssh://git@gitlab-ee.zhenguanyu.com/mobdev/conantool.git
```

### 更新到最新版本

```bash
uv tool upgrade conantool
```

### 验证安装

```bash
which conan
```

## 任务识别与命令选择

根据用户需求自动选择对应命令：

| 用户需求 | 命令 | 说明 |
|---------|------|------|
| 获取验证码、短信验证码 | `sms` | 获取指定手机号的验证码 |
| 查询用户信息、用户详情、userId 查手机号、手机号查 userId | `user` | 根据 userId 查询手机号，或根据手机号查询 userId |
| 日志回捞、创建回捞请求 | `mqtt` | 创建或查看日志回捞记录 |
| 下载日志、用户日志 | `userlog` | 下载用户上传或回捞的日志文件 |
| 登录授权、获取 Cookie | `auth` | 打开 Chrome 触发登录授权 |
| 验证收据、App Store 收据 | `production`/`sandbox` | 验证剪切板中的收据 |

## 命令使用

所有命令必须使用完整参数模式执行，确保所有必需参数都已提供。

### sms - 获取验证码

```bash
sms <手机号> --env <环境>
```

**参数：**
- `手机号`: 11位手机号码（必需）
- `--env`: 环境选择，`online`=线上，`test`=测试（必需，默认使用 `online`）

**示例：**
```bash
sms 10012345678 --env online
```

### user - 查询用户信息

根据 userId 查询手机号，或根据手机号查询 userId。

```bash
user <用户ID或手机号> --env <环境>
```

**参数：**
- `用户ID或手机号`: 用户标识，可传入 userId 或手机号（必需）
- `--env`: 环境选择，`online`=线上，`test`=测试（必需，默认使用 `online`）

**示例：**
```bash
# 根据 userId 查询手机号
user 123456789 --env online

# 根据手机号查询 userId
user 10012345678 --env online
```

### mqtt - 日志回捞

```bash
# 创建回捞请求
mqtt <用户ID> --env <环境> --action create --ldap <LDAP账号> --desc "<回捞原因>"

# 查看回捞记录
mqtt <用户ID> --env <环境> --action list
```

**参数：**
- `用户ID`: 目标用户 ID（必需）
- `--env`: 环境选择，`online`=线上，`test`=测试（必需，默认使用 `online`）
- `--action`: 操作类型，`create`=创建回捞请求，`list`=查看回捞记录（必需）
- `--ldap`: 创建者 LDAP 账号（action=create 时必需）
- `--desc`: 日志回捞备注说明（action=create 时必需）

**示例：**
```bash
mqtt 123456789 --env online --action create --ldap zhangsan --desc "用户反馈卡顿"
mqtt 123456789 --env online --action list
```

### userlog - 下载用户日志

```bash
userlog <用户ID> --env <环境> --app <App版本> --download <下载类型>
```

**参数：**
- `用户ID`: 目标用户 ID（必需）
- `--env`: 环境选择，`online`=线上，`test`=测试（必需，默认使用 `online`）
- `--app`: App 版本，`zebra`=斑马版，`creta`=服务版（必需，默认使用 `zebra`）
- `--download`: 下载类型，`all`=全部，`upload`=用户上传，`mqtt`=回捞日志（必需，默认使用 `all`）

**示例：**
```bash
userlog 123456789 --env online --app zebra --download all
userlog 123456789 --env online --app zebra --download mqtt
```

### auth - 登录授权

```bash
auth
```

打开 Chrome 访问 gerrit.zhenguanyu.com，触发登录授权获取 Cookie。

### production/sandbox - 验证收据

```bash
production  # 验证生产环境收据
sandbox     # 验证沙盒环境收据
```

验证剪切板中的 App Store 收据。

## 执行流程

### 1. 检查工具安装

执行任务前，先检查 conanTool 是否已安装：

```bash
which conan
```

如未安装或命令不存在，先执行安装命令。

### 2. 确定参数

根据任务需求确定以下参数：

| 参数 | 默认值 | 说明 |
|------|--------|------|
| `--env` | `online` | 除非用户明确提到测试环境 |
| `--app` | `zebra` | 除非用户明确提到服务版 |
| `--download` | `all` | 除非用户明确指定下载类型 |
| `--ldap` | 需询问用户 | 日志回捞时需要提供 |
| `--desc` | 从用户问题提取 | 日志回捞原因描述 |

### 3. 执行命令

```bash
# 获取验证码
sms 10012345678 --env online

# 查询用户信息
user 123456789 --env online

# 创建日志回捞
mqtt 123456789 --env online --action create --ldap zhangsan --desc "用户反馈卡顿"

# 下载用户日志
userlog 123456789 --env online --app zebra --download all
```

## 常见任务示例

### 用户反馈问题排查

```bash
# 1. 获取用户信息
user <用户ID> --env online

# 2. 创建日志回捞
mqtt <用户ID> --env online --action create --ldap <LDAP> --desc "<问题描述>"

# 3. 等待日志回捞完成后下载
userlog <用户ID> --env online --app zebra --download mqtt
```

### 验证用户登录问题

```bash
# 1. 查询用户信息
user <手机号> --env online

# 2. 获取新验证码测试
sms <手机号> --env online
```

## 注意事项

1. 执行命令前确保 conanTool 已安装且为最新版本
2. 所有命令必须提供完整参数，不能省略
3. 日志回捞需要等待用户打开 App 后才会上传日志
4. 环境参数默认使用 `online`，除非用户明确指定测试环境
