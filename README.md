# VLC 电视直播插件

在 VLC 里一键加载公开 IPTV 播放列表。插件本身不依赖本地 m3u 文件，也不需要 Node、Python 或其它外部程序。

当前版本：`tv_live.lua` v2.0

## 支持的列表

| 菜单项 | 来源 |
|---|---|
| 中国频道 | iptv-org 中国列表 |
| 华语频道 | iptv-org 华语列表 |
| 新闻频道 | iptv-org 新闻列表 |
| 全部公开频道 | iptv-org 总列表 |

这些列表由 iptv-org 公开维护。频道能否播放取决于当时的公开流是否可用。

## 环境要求

- VLC 3.0 及以上（已在 Windows + VLC 3.0.24 验证）
- 能访问 `iptv-org.github.io` 以及列表中的直播地址

## 安装

### 方法一：一键安装（Windows）

1. 下载本仓库
2. 双击 `install.bat`
3. 重启 VLC

### 方法二：手动安装

1. 把 `tv_live.lua` 复制到 VLC 用户扩展目录：

   - Windows：`%APPDATA%\vlc\lua\extensions\`
   - macOS：`~/Library/Application Support/org.videolan.vlc/lua/extensions/`
   - Linux：`~/.local/share/vlc/lua/extensions/`

   如果 `extensions` 目录不存在，先自己创建。

2. 重启 VLC

## 使用

1. 打开 VLC
2. 菜单选择 **视图 → 扩展 → 电视直播**
3. 插件会立即加载默认的「中国频道」列表并开始播放
4. 再次打开该菜单，可切换到华语、新闻或全部公开频道

## 说明

- 发给别人时，只需要 `tv_live.lua` 这一个文件
- 不需要准备本地播放源，也不需要改路径
- 本仓库不提供 `.vle` 包；部分 VLC 构建缺少 zip 模块，直接安装 `.lua` 更稳妥

## 已知限制

- 公开直播地址可能失效，某个频道打不开时换下一个即可
- 列表内容由上游维护，频道数量会变化
- 需要网络；离线无法加载这些列表

## 文件

| 文件 | 说明 |
|---|---|
| `tv_live.lua` | 插件本体 |
| `install.bat` | Windows 安装脚本 |
| `README.md` | 使用说明 |
