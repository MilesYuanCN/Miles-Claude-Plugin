#!/bin/bash

# 斑马移动端代码格式化脚本
# 在文件写入或编辑后自动执行

# 获取修改的文件路径
FILE_PATH="${CLAUDE_TOOL_INPUT_FILE_PATH:-}"

if [ -z "$FILE_PATH" ]; then
    exit 0
fi

# 获取文件扩展名
EXT="${FILE_PATH##*.}"

# 根据文件类型执行对应的格式化
case "$EXT" in
    ts|tsx|js|jsx)
        # 检查是否有 prettier
        if command -v prettier &> /dev/null; then
            prettier --write "$FILE_PATH" 2>/dev/null || true
        fi
        ;;
    dart)
        # Flutter 项目
        if command -v dart &> /dev/null; then
            dart format "$FILE_PATH" 2>/dev/null || true
        fi
        ;;
    kt|java)
        # Android 原生项目
        if command -v ktlint &> /dev/null && [ "$EXT" = "kt" ]; then
            ktlint -F "$FILE_PATH" 2>/dev/null || true
        fi
        ;;
    swift)
        # iOS 原生项目
        if command -v swiftformat &> /dev/null; then
            swiftformat "$FILE_PATH" 2>/dev/null || true
        fi
        ;;
esac

exit 0
