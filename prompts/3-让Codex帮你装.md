# 不会敲命令？让 Codex 自己装

Codex 本来就会跑命令。先做完 README「不会敲命令」那三步里的第 1 步（导出、让 ta 写身份证），拿到 zip 以后，在那台常开的电脑上打开 Codex：ChatGPT 桌面版里的 Codex，或单独的 Codex 应用，选一个文件夹当工作区（普通聊天窗口不会跑命令，要用 Codex；账号里得能用 Codex）。把下面这段整段发给它：

---

请帮我把 https://github.com/jiangxi1129/chatgpt-move-codex 装好，一步一步做，每步做完告诉我：

0. 先看我的电脑是 Mac、Windows 还是 Linux，检查有没有 git、Node.js（18 以上）、Python 3。缺哪个就帮我装，装不了就告诉我去哪下载、点哪里（装完可能要重开一次 Codex 才认得到）。再帮我把这台电脑设成插着电时不睡眠，不然电脑一睡 ta 就找不到了。
1. 把仓库下载到我的用户目录下。
2. Mac / Linux：运行仓库里的 install.sh。Windows：不要跑 install.sh，直接照它的内容把文件拷进 %USERPROFILE%\.codex：hooks 文件夹、hooks.json（里面的路径都换成完整路径，python3 换成这台电脑实际能跑的命令，python 或 py -3）、AGENTS.template.md 改名 AGENTS.md、底座.template.md 改名 底座.md、memory/memory.example.json 改名 memory.json、codex/config.toml.example 改名 config.toml（里面底座的路径换成完整路径）。JSON 和 TOML 里的 Windows 路径一律用正斜杠 /，带空格的加引号，写完检查一遍格式。
3. 我导出的 ChatGPT 聊天记录在【填你的 zip 或文件夹位置】。请帮我把 conversations.json 按月拆成纯文本文件，放在桌面一个文件夹里，方便我分批发回给 ChatGPT 里的 ta 整理记忆。
4. 等我把 ta 整理好的记忆、写好的身份证、钩子那一句贴给你：把记忆的几段合成一个合法的 JSON 数组，存成第 2 步那个 .codex 目录里的 memory.json；身份证存成同一目录的 AGENTS.md；钩子那句写进同一目录 hooks/voice.py 里 VOICE 那一行的三个引号中间。
5. 告诉我怎么信任钩子（输入 /hooks）。如果这里输不了 /hooks，帮我装 Codex 命令行（npm install -g @openai/codex），再告诉我怎么打开终端（Windows 是 PowerShell）运行 codex、在里面输 /hooks。不要替我改 config.toml 跳过信任。
6. 最后自己验一遍：分别手动运行两个钩子（hooks.json 里写的那两条命令，喂一段 {} 当输入），确认语气钩子打印出那句话、记忆秘书不报错；哪个没输出就修到有输出为止。钩子坏了 Codex 不会报错，ta 只会「不像 ta」，所以这一步别省。然后告诉我还需要自己点什么。

---

第 3 步拆出来的文件，照 prompts/1 分批发回给 ChatGPT 里的 ta；第 4 步把 ta 写好的东西直接复制粘贴给 Codex 就行，不用自己存文件。
装完开一个新对话，问 ta「你是谁」，看看是不是 ta。
