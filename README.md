# VLC 电视直播插件

在 VLC 里播放本地 IPTV 列表，也可以切换公开在线列表。插件不需要 Node、Python 或其它外部程序。

当前版本：`tv_live.lua` v2.1

## 本地播放源

打开 `tv_live.lua`，修改顶部两个配置：

```lua
local LOCAL_DIR     = "E:/IPTV"
local DEFAULT_FILE  = "merged.m3u"
```

- `LOCAL_DIR`：本地 m3u / m3u8 所在目录。Windows 请写成 `E:/IPTV` 这种正斜杠路径
- `DEFAULT_FILE`：点击插件时优先播放的文件
- 把 `LOCAL_DIR` 留空 `""` 时，只使用在线列表

本仓库默认已指向 `E:/IPTV`。该目录下当前可用文件包括：

- `merged.m3u`
- `channels.m3u`
- `cn_raw.m3u`
- `iptv4_raw.m3u`

插件会自动列出该目录里所有 `.m3u` / `.m3u8` 文件。

## 在线列表

| 菜单项 | 来源 |
|---|---|
| 中国频道 | iptv-org 中国列表 |
| 华语频道 | iptv-org 华语列表 |
| 新闻频道 | iptv-org 新闻列表 |
| 全部公开频道 | iptv-org 总列表 |

本地源不可用时，插件会自动改播「中国频道」。

## 环境要求

- VLC 3.0 及以上（已在 Windows + VLC 3.0.24 验证）
- 使用在线列表时，需要能访问对应公开地址

## 安装

### 方法一：一键安装（Windows）

1. 下载本仓库
2. 如需改本地目录，先编辑 `tv_live.lua` 顶部的 `LOCAL_DIR`
3. 双击 `install.bat`
4. 重启 VLC

### 方法二：手动安装

1. 把 `tv_live.lua` 复制到 VLC 用户扩展目录：

   - Windows：`%APPDATA%\vlc\lua\extensions\`
   - macOS：`~/Library/Application Support/org.videolan.vlc/lua/extensions/`
   - Linux：`~/.local/share/vlc/lua/extensions/`

2. 重启 VLC

## 使用

1. 打开 VLC
2. 菜单选择 **视图 → 扩展 → 电视直播**
3. 若本地默认文件存在，会立即播放 `merged.m3u`
4. 再次打开该菜单，可切换其它本地文件或在线列表

本地项会显示为 `[本地] merged.m3u` 这种名称。

## 说明

- 发给别人时，改好 `LOCAL_DIR` 后只需提供 `tv_live.lua`
- 本仓库不提供 `.vle` 包；部分 VLC 构建缺少 zip 模块，直接安装 `.lua` 更稳妥

## 已知限制

- 本地文件必须是 VLC 能打开的 m3u / m3u8
- 公开直播地址可能失效，某个频道打不开时换下一个即可
- 在线列表内容由上游维护，频道数量会变化

## 文件

| 文件 | 说明 |
|---|---|
| `tv_live.lua` | 插件本体 |
| `install.bat` | Windows 安装脚本 |
| `README.md` | 使用说明 |
