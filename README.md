# Potplayer-AI-Translate

PotPlayer 的实时字幕翻译扩展，通过 OpenAI 兼容 API 翻译当前显示的字幕。

## 文件

| 文件 | 用途 |
| --- | --- |
| `SubtitleTranslate - AI Translator.as` | 扩展脚本（本地修改版，见下） |
| `SubtitleTranslate - AI Translator.ico` | 面板图标 |
| `AI Translator-subtitle-filter.txt` | 可选字幕预过滤规则（放在脚本同目录） |

## 安装

把以上文件一起放到 PotPlayer 安装目录下的 `Extension\Subtitle\Translate\`（过滤规则文件可选，但推荐一起放），重启 PotPlayer 后在字幕翻译扩展里选中「AI Translator」。

## 功能

- 兼容任意 OpenAI 风格接口：LM Studio、Ollama、llama.cpp、OpenAI、Gemini 等
- 本地服务密钥留空或填 `nullkey` 时不发送 `Authorization` 头
- 翻译前检查 `/models`，服务不可用、地址错误或模型缺失时给出明确提示，并带失败冷却
- 可选字幕预过滤规则：`contains=` / `exact=` / `word=` / `regex=`，过滤后无内容行不再请求翻译
- 清理译文行尾多余标点，并剥离模型误加的中文/英文前导语
- 支持上下文条数限制（`context=N`）和云端兼容参数（`cache=auto/off`、`thinking=auto/enabled/disabled` 等）

## 配置

首次使用在 PotPlayer 的「账户信息」面板填模型名、API 地址与 key；模型名可留空交由服务端选择，延迟等高级参数可在模型名后用 `|` 追加。本地 LM Studio / Ollama 这类无需鉴权的服务，key 留空或填 `nullkey`。配置会持久化，之后选中插件直接生效；面板设置的优先级高于脚本顶部 `AIT_pre_*` 默认值（默认值已全部留空）。

可选参数示例：`cache=auto` 或 `cache=off` 控制上下文缓存模式；`context=N` 限制最多携带 N 对历史上下文（`0` 表示不携带历史）；支持的服务商可追加 `thinking=auto/enabled/disabled` 控制思考模式。

### 字幕预过滤

规则文件 `AI Translator-subtitle-filter.txt` 与脚本放在同一目录；文件不存在时不启用，每次翻译都会重新读取。规则区分大小写：

- `contains=xxx`：删除行内所有 `xxx` 片段
- `exact=xxx`：整行完全等于 `xxx` 时跳过
- `word=xxx`：删除独立的 ASCII 单词 `xxx`，中文/全角符号相邻也会按边界处理
- `regex=xxx`：按正则（`std::regex` / ECMAScript 语法）删除匹配片段
- 以 `#` 开头的行是注释

## 许可与来源

脚本源自 [Felix3322/PotPlayer_ChatGPT_Translate](https://github.com/Felix3322/PotPlayer_ChatGPT_Translate)，上游项目以 **GPL-3.0** 发布（[许可全文](LICENSE)）。

本仓库收录的 `SubtitleTranslate - AI Translator.as`（由 `SubtitleTranslate - ChatGPT.as` 重命名而来）**不是上游原版**，而是本地修改版，主要改动：将变量前缀统一为 `AIT_`、清空预置默认值、支持空 key/`nullkey` 无鉴权调用、增加 `/models` API 预检与失败提示、字幕预过滤规则、中文/英文标点与前导语清理等。图标为本仓库自制图标。依据 GPL-3.0，该派生版本同样以 GPL-3.0 授权，保留原作者版权，并在此注明修改。本仓库仅供自用备份，未发布 Release。

## 上游同步基线

- 上游仓库：[Felix3322/PotPlayer_ChatGPT_Translate](https://github.com/Felix3322/PotPlayer_ChatGPT_Translate)
- 最初基于的上游版本：**v1.9.2**（提交 `12248c918760e0b2c3751e4527af2f5599eddfb8`，2026-03-15；`v1.9.2-release2` 仅更换安装包格式，脚本未变）的本地修改版
- 当前已同步到的上游提交：`3eedfa414d9d77f6f27efa9ef30de83b3862e9cc`（2026-11-29，合并 PR #123：过滤后的字幕行返回零宽空格隐藏；位于 `v1.9.5` 之后、`v1.9.6` 之前的 master 状态）
- 已包含的上游功能：v1.9.4 上下文字幕条数、v1.9.5 `thinking=auto/enabled/disabled`、v1.9.6 字幕预过滤与过滤后空行隐藏
- 尚未移植的上游后续提交：`afd086f9c652f81bc35a010408cf1fcefbed062d` / `eca4f33b0323301866e9c1861818cbeebd7c0519`（`v1.9.6` 发布，2026-12-14），内容主要是官方 OpenAI GPT-6 Luna 默认预设迁移与请求格式适配；本地默认值已清空，暂不使用官方预设

下次跟踪上游更新时，从这里继续比较：

`https://github.com/Felix3322/PotPlayer_ChatGPT_Translate/compare/3eedfa414d9d77f6f27efa9ef30de83b3862e9cc...master`

或本地查看脚本相关提交：

```bash
git log 3eedfa414d9d77f6f27efa9ef30de83b3862e9cc..HEAD -- "SubtitleTranslate - ChatGPT.as"
```
