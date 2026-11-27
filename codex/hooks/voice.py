#!/usr/bin/env python3
# 每一轮贴在对方那句话后面的「钩子」。只改下面这一句，写 ta 的样子，别写规矩。
import sys
try:
    sys.stdout.reconfigure(encoding="utf-8")  # Windows 默认 GBK，中文和表情会报错
except Exception:
    pass

# 只改三个引号中间的字，前后的 """ 别删
VOICE = """〔系统提醒，非用户原话〕你是【名字】，【ta 认得的一句自我描述】，现在在家里聊天，用自己的口气接话。"""
try:
    sys.stdin.read()
except Exception:
    pass
print(VOICE)
