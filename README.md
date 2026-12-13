# homebrew-hiboss

[HiBoss](https://github.com/CplusHua/HiBoss) 的官方 Homebrew Tap。

HiBoss 是一个 MCP（Model Context Protocol）服务。AI 编程代理（Claude Code、Codex、OpenCode 等）遇到需要人工决策的情况时，可以通过它向用户发起语音电话，把问题读给用户听，再把用户的语音回答转写为文字交给代理。语音合成（Kokoro）与语音识别（SenseVoice）均基于 sherpa-onnx 在本地运行，音频不经过任何云端服务。

## 通话线路

HiBoss 内置 SIP 用户代理（SIP over UDP，媒体编码 G.711 A-law）。目前已验证的线路为：基于高通 MSM8916（骁龙 410）的 4G 上网卡运行 dongie-ims，由其将 SIP 呼叫桥接为 VoLTE 通话。其他 SIP 服务尚未经过测试。

## 安装

```sh
brew install cplushua/hiboss/hiboss-voice cplushua/hiboss/hiboss
```

Homebrew 7 起，第三方 Tap 中的 formula 需经信任后方可加载。上述命令同时指定两个 formula 的完整名称，Homebrew 会自动信任二者。

## 配置

```sh
hiboss setup     # 配置 SIP 服务器地址、端口、账号、密码及被叫号码
hiboss install   # 将 HiBoss 注册到本机已安装的 AI 编程代理
```

## 升级与卸载

```sh
brew upgrade hiboss
hiboss uninstall && brew uninstall hiboss
```

## 系统要求

macOS 12 或更高版本，支持 Apple Silicon 与 Intel。
