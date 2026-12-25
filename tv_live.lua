--[[--------------------------------------------------------------------------
  电视直播 (tv_live.lua)  --  VLC 3.x Lua 扩展  v2.0
  在「视图 -> 扩展 -> 电视直播」中加载公开 IPTV 播放列表。
  不依赖本地 m3u 文件，也不调用外部程序。
--------------------------------------------------------------------------]]

local VERSION = "2.0"

-- 每项：{ 显示名, 播放列表直链 }
-- 默认播放第一项。
local SOURCES = {
    { "中国频道", "https://iptv-org.github.io/iptv/countries/cn.m3u" },
    { "华语频道", "https://iptv-org.github.io/iptv/languages/zho.m3u" },
    { "新闻频道", "https://iptv-org.github.io/iptv/categories/news.m3u" },
    { "全部公开频道", "https://iptv-org.github.io/iptv/index.m3u" },
}

local function play_url(name, url)
    pcall(function() vlc.playlist.clear() end)
    local added = 0
    local ok = pcall(function()
        added = vlc.playlist.add({ { path = url, name = name } })
    end)
    if ok and added and added > 0 then
        pcall(function() vlc.playlist.play() end)
        vlc.msg.info("[tv_live] loaded: " .. tostring(name))
        return true
    end
    vlc.msg.err("[tv_live] failed: " .. tostring(url))
    return false
end

function descriptor()
    return {
        title       = "电视直播",
        version     = VERSION,
        author      = "local",
        shortdesc   = "电视直播",
        description = "加载公开 IPTV 播放列表。不依赖本地文件或外部程序。",
        capabilities = { "menu" },
    }
end

function activate()
    local src = SOURCES[1]
    play_url(src[1], src[2])
end

function deactivate()
end

function menu()
    local titles = {}
    for i, src in ipairs(SOURCES) do
        titles[i] = src[1]
    end
    return titles
end

function trigger_menu(id)
    local src = SOURCES[id]
    if not src then return end
    play_url(src[1], src[2])
end
