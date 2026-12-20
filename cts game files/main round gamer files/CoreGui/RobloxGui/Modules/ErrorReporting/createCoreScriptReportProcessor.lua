-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ErrorReporting.createCoreScriptReportProcessor
-- Decompile time: 1.43 ms

local ContentProvider = game:GetService("ContentProvider")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local function getStaticAttributes()
    -- Line: 8
    -- upvalues: RunService (val), ContentProvider (val), UserInputService (val), HttpService (val)
    return {
        LocalVersion = RunService:GetRobloxVersion(),
        BaseUrl = ContentProvider.BaseUrl,
        PlaceId = game.PlaceId,
        Platform = UserInputService:GetPlatform().Name,
        UserAgent = HttpService:GetUserAgent(),
        CoreScriptVersion = RunService:GetCoreScriptVersion(),
    }
end

return function(a1)
    -- Line: 22
    -- upvalues: getStaticAttributes (val), Players (val), RunService (val)
    -- types: a1: table?
    local u3 = a1

    if not u3 then
        u3 = getStaticAttributes()
    end

    return function(a1) -- Line: 25; upvalues: u3 (val), Players (upval), RunService (upval)
        a1:addAttributes(u3)
        a1:addAttributes({PlayerCount = #Players:GetPlayers()})
        a1:addAttributes({RobloxChannel = RunService:GetRobloxClientChannel()})

        return a1
    end, u3
end