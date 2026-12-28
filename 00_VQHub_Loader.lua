local PLACE_STEAL_AN_EGG = 107778070777162
local BASE_URL = "https://raw.githubusercontent.com/vquanios1301/vquanchimto/main/"
local LOCAL_MAP = {
    [PLACE_STEAL_AN_EGG] = {
        localFile = "03_VQHub_StealAnEgg.lua",
        remoteFile = "03_VQHub_StealAnEgg.lua",
    },
    default = {
        localFile = "01_VQHub_BloxFruits.lua",
        remoteFile = "01_VQHub_BloxFruits.lua",
    },
}

local function loadChunkSource(entry)
    if type(isfile) == "function" and type(readfile) == "function" then
        local okExists, exists = pcall(isfile, entry.localFile)
        if okExists and exists then
            local okRead, content = pcall(readfile, entry.localFile)
            if okRead and type(content) == "string" and #content > 0 then
                return content
            end
        end
    end
    return game:HttpGet(BASE_URL .. entry.remoteFile)
end

local entry = LOCAL_MAP[game.PlaceId] or LOCAL_MAP.default
local ok, err = pcall(function()
    local source = loadChunkSource(entry)
    source = source:gsub("https://pastefy%.app/xeldeexf/raw", "https://raw.githubusercontent.com/vquanios1301/vquanchimto/main/02_VQHub_BloxFruits_UI.lua")
    source = source:gsub("https://raw%.githubusercontent%.com/teddyhubdev/diepvy/refs/heads/main/TeddyHub%.lua", "https://raw.githubusercontent.com/vquanios1301/vquanchimto/main/01_VQHub_BloxFruits.lua")
    source = source:gsub("https://raw%.githubusercontent%.com/teddyhubdev/diepvy/refs/heads/main/HopBoss%.lua", "https://raw.githubusercontent.com/vquanios1301/vquanchimto/main/HopBoss.lua")
    source = source:gsub("TeddyHubBananaNotifications", "VQHubBananaNotifications")
    local chunk, compileErr = loadstring(source)
    if not chunk then
        error(compileErr or "failed to compile hub chunk")
    end
    return chunk()
end)

if not ok then
    warn("[VQ Hub] load failed: " .. tostring(err))
end
