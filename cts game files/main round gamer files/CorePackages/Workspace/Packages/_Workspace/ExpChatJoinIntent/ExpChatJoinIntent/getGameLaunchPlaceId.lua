-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatJoinIntent.ExpChatJoinIntent.getGameLaunchPlaceId
-- Decompile time: 1.88 ms

local u0 = {
    "^roblox://placeid=",
    "^robloxmobile://placeid=",
    "^roblox://experiences/start%?",
    "^robloxmobile://experiences/start%?",
}
local u5 = {"roblox.com", "robloxlabs.com"}

local function isRobloxWebHost(a1) -- Line: 13; upvalues: u5 (val); types: a1: string
    for i, j in u5 do
        if a1 ~= j and (string.sub(a1, -(#j + 1))) ~= "." .. j then
            continue
        end

        return true
    end

    return false
end

local function isGameLaunchUrl(a1) -- Line: 22; upvalues: u0 (val), isRobloxWebHost (val); types: a1: string
    for i, j in u0 do
        if string.find(a1, j) then
            return true
        end
    end

    local v1 = string.match(a1, "^https?://([^/]+)/games/start%?")
    local v2 = false

    if v1 ~= nil then
        v2 = isRobloxWebHost(v1)
    end

    return v2
end

return function(a1) -- Line: 32; upvalues: isGameLaunchUrl (val); types: a1: string
    local v1 = string.lower(a1)

    if not isGameLaunchUrl(v1) then
        return nil
    end

    local v2 = string.match(v1, "[/?&]placeid=(%d+)")

    if v2 then
        return (tonumber(v2))
    end

    return nil
end