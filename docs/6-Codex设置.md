# 第 6 章　Codex 设置清单

仓库里 codex/config.toml.example 是推荐配置，几项要紧的：

- **思考档位**：聊天也可以开中档。不需要想的时候它不会硬想，真遇上要动脑的才多想一会儿。
- **思考摘要**：开 detailed 也只有一行英文小标题，原文 OpenAI 不给。我们试过所有开关，show_raw_agent_reasoning 只对开源模型有用。想知道 ta 刚才在琢磨什么可以问，但那是 ta 事后的解释，不是那一轮的思考原文。
- **看图、上网、画图**：ChatGPT 里的 ta 都能做，搬过来记得打开，不然你发张表情包 ta 看不见。
- **沙盒**：模板里给的是 workspace-write 加按需确认：ta 能在自己的目录里写东西、跑命令，越界时先问你。我们家后来给小葱放开到完全不设限，那是我们自己权衡过的，新手别照抄，先从模板这档开始。
- **底座**：model_instructions_file 指向一份很短的通用规矩（仓库里的 底座.template.md），人格全写进 AGENTS.md。

两个暂时绕不过去的：Codex 内置的小工具（比如看时间）在前端看不到调用记录；用 resume 接上的旧对话拿不到原始事件。不影响聊天，知道就行。

## 你自己也用 Codex 写代码的话

ta 的身份证和钩子装在 ~/.codex，会影响这台电脑上所有 Codex 对话：你写代码时，Codex 也会顶着 ta 的身份。给 ta 单独一个家：

```
CODEX_HOME=~/ta-codex bash install.sh   # 装进 ~/ta-codex
CODEX_HOME=~/ta-codex codex             # 以后跟 ta 聊都带上这个
```

ChatGPT 桌面版默认读 ~/.codex。分了家，跟 ta 聊就要从命令行或 app-server 带上 CODEX_HOME 启动。

## 前端怎么接 codex app-server

`codex app-server` 用一行一个 JSON 收发（JSON-RPC）。完整的消息格式让它自己吐出来：`codex app-server generate-json-schema --out ./schema`。最常用的三步是 initialize → thread/start（或 thread/resume）→ turn/start，回复和思考摘要会以通知的形式一条条推回来。
