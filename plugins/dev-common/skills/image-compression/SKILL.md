---
name: image-compression
description: 使用 TinyPNG API 压缩 PNG、JPEG、WebP、AVIF 格式图片，减小文件体积同时保持视觉质量。用于用户提到"压缩图片"、"优化图片大小"、"减小图片体积"、"tinypng"、"批量压缩图片"，或需要处理图片资源优化时。
---

# TinyPNG 图像压缩技能

本技能提供使用 TinyPNG API 压缩图像的能力。

## 适用场景

- 压缩 PNG、JPEG、WebP、AVIF 格式图片
- 批量压缩多个图片文件
- 在保持图像质量的前提下减小文件体积

## API 配置

- API 端点: `https://api.tinify.com`
- API Key: `ZScgrXBK974PFbVGqQwfMHKg3DspJstp`
- 认证方式: HTTP Basic Auth，用户名为 `api`，密码为 API Key

## 压缩流程

### 1. 上传并压缩图片

使用 curl 上传本地图片文件进行压缩:

```bash
curl https://api.tinify.com/shrink \
     --user api:ZScgrXBK974PFbVGqQwfMHKg3DspJstp \
     --data-binary @<图片路径> \
     --dump-header /dev/stdout
```

响应会在 `Location` header 中返回压缩后图片的下载 URL。

### 2. 下载压缩后的图片

使用 Location header 中返回的 URL 下载压缩后的图片:

```bash
curl <Location-URL> \
     --user api:ZScgrXBK974PFbVGqQwfMHKg3DspJstp \
     --output <输出路径>
```

## 使用示例

### 压缩单个图片

```bash
# 第一步：上传并压缩
curl https://api.tinify.com/shrink \
     --user api:ZScgrXBK974PFbVGqQwfMHKg3DspJstp \
     --data-binary @image.png \
     --dump-header /dev/stdout

# 第二步：下载压缩后的图片（使用返回的 Location URL）
curl https://api.tinify.com/output/xxxxx \
     --user api:ZScgrXBK974PFbVGqQwfMHKg3DspJstp \
     --output image-compressed.png
```

### 批量压缩

对于批量压缩，遍历目录中的图片文件，对每个文件执行压缩流程。

## 注意事项

1. API 有每月压缩次数限制，响应 header 中的 `Compression-Count` 显示当月已用次数
2. 支持的图片格式: PNG、JPEG、WebP、AVIF
3. 压缩是有损的，但 TinyPNG 使用智能压缩算法，视觉差异极小
4. 所有请求必须通过 HTTPS 发送
