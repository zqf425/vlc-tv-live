--[[--------------------------------------------------------------------------
  电视直播 (tv_live.lua)  --  VLC 3.x Lua 扩展  v2.1
  在「视图 -> 扩展 -> 电视直播」中播放本地或公开 IPTV 列表。
  本地目录可改；本机默认读取 E:/IPTV。
  Windows 路径请用正斜杠，例如 "E:/IPTV"。
--------------------------------------------------------------------------]]

local VERSION = "2.1"

-- 本机指定的本地播放源目录。留空 "" 则只使用下面的在线列表。
local LOCAL_DIR     = "E:/IPTV"
-- 激活插件时优先播放的本地文件；不存在则改播第一个在线源。
local DEFAULT_FILE  = "merged.m3u"

-- 每项：{ 显示名, 播放列表直链 }
local REMOTE_SOURCES = {
    { "中国频道", "https://iptv-org.github.io/iptv/countries/cn.m3u" },
    { "华语频道", "https://iptv-org.github.io/iptv/languages/zho.m3u" },
    { "新闻频道", "https://iptv-org.github.io/iptv/categories/news.m3u" },
    { "全部公开频道", "https://iptv-org.github.io/iptv/index.m3u" },
}

local function path_join(dir, name)
    dir  = tostring(dir):gsub("\\", "/")
    name = tostring(name):gsub("\\", "/")
    if dir:sub(-1) == "/" then
        return dir .. name
    end
    return dir .. "/" .. name
end

local function to_file_uri(path)
    local p = tostring(path):gsub("\\", "/")
    if p:match("^%a:") then
        return "file:///" .. p
    elseif p:sub(1, 1) == "/" then
        return "file://" .. p
    end
    return "file:///" .. p
end

local function list_local_sources()
    local names = {}
    if LOCAL_DIR == nil or LOCAL_DIR == "" then
        return names
    end
    local entries = nil
    if vlc and vlc.io and vlc.io.readdir then
        local ok, ret = pcall(function() return vlc.io.readdir(LOCAL_DIR) end)
        if ok then entries = ret end
    end
    if type(entries) == "table" then
        for _, n in ipairs(entries) do
            local low = tostring(n):lower()
            if low:match("%.m3u$") or low:match("%.m3u8$") then
                names[#names + 1] = n
            end
        end
    end
    table.sort(names)
    for i, n in ipairs(names) do
        if n == DEFAULT_FILE then
            table.remove(names, i)
            table.insert(names, 1, n)
            break
        end
    end
    return names
end

local function play_path(name, path)
    pcall(function() vlc.playlist.clear() end)
    local added = 0
    local ok = pcall(function()
        added = vlc.playlist.add({ { path = path, name = name } })
    end)
    if ok and added and added > 0 then
        pcall(function() vlc.playlist.play() end)
        vlc.msg.info("[tv_live] loaded: " .. tostring(name))
        return true
    end
    vlc.msg.err("[tv_live] failed: " .. tostring(path))
    return false
end

local function play_local(filename)
    return play_path(filename, to_file_uri(path_join(LOCAL_DIR, filename)))
end

local function play_remote(name, url)
    return play_path(name, url)
end

local function build_menu()
    local titles, actions = {}, {}
    for _, name in ipairs(list_local_sources()) do
        titles[#titles + 1] = "[本地] " .. name
        actions[#actions + 1] = { kind = "local", value = name }
    end
    for _, src in ipairs(REMOTE_SOURCES) do
        titles[#titles + 1] = src[1]
        actions[#actions + 1] = { kind = "remote", name = src[1], value = src[2] }
    end
    return titles, actions
end

function descriptor()
    return {
        title       = "电视直播",
        version     = VERSION,
        author      = "local",
        shortdesc   = "电视直播",
        description = "播放本地指定目录中的 m3u 源，也可切换公开 IPTV 列表。",
        capabilities = { "menu" },
    }
end

function activate()
    local locals = list_local_sources()
    if #locals > 0 then
        local chosen = locals[1]
        for _, name in ipairs(locals) do
            if name == DEFAULT_FILE then
                chosen = name
                break
            end
        end
        if play_local(chosen) then
            return
        end
    end
    local src = REMOTE_SOURCES[1]
    play_remote(src[1], src[2])
end

function deactivate()
end

function menu()
    local titles = build_menu()
    return titles
end

function trigger_menu(id)
    local _, actions = build_menu()
    local act = actions[id]
    if not act then return end
    if act.kind == "local" then
        play_local(act.value)
    else
        play_remote(act.name, act.value)
    end
end
