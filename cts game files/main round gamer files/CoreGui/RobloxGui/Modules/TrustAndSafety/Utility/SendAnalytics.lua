-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Utility.SendAnalytics
-- Decompile time: 2.03 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local EventIngestService = game:GetService("EventIngestService")
local getPlatformTarget = if not require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagShareGetPlatformTargetImpl() then
    function() -- Line: 12; upvalues: UserInputService (val)
        local v1
        local None = Enum.Platform.None

        pcall(function() -- Line: 18; upvalues: None (ref), UserInputService (upval)
            None = UserInputService:GetPlatform()
        end)

        local v2 = true

        if None ~= Enum.Platform.Windows then
            v2 = None == Enum.Platform.OSX
        end

        local v3 = true

        if None ~= Enum.Platform.IOS then
            v3 = None == Enum.Platform.Android
        end

        v3 = v3 or None == Enum.Platform.UWP
        local v4 = true

        if None ~= Enum.Platform.XBox360 then
            v4 = None == Enum.Platform.XBoxOne
        end

        local v5 = v4

        if not v5 then
            v5 = true

            if None ~= Enum.Platform.PS3 then
                v5 = None == Enum.Platform.PS4
            end
        end

        v5 = v5 or None == Enum.Platform.WiiU

        if v2 then
            v1 = "client"
        elseif v3 then
            v1 = "mobile"
        elseif not v5 then
            local v6 = None
            v1 = "unknownLua" .. tostring(v6)
        else
            v1 = "console"
        end

        return v1
    end
else
    require(CorePackages.Workspace.Packages.Analytics).getPlatformTarget

return function(a1, a2, a3) -- Line: 49; upvalues: getPlatformTarget (ref), EventIngestService (val)
    assert(type(a1) == "string", "Expected eventContext to be a string")
    assert(type(a2) == "string", "Expected eventName to be a string")
    assert(type(a3) == "table", "Expected eventTable to be a table")

    local v1 = getPlatformTarget()
    local v2 = if a3 then a3 else {}
    v2.universeId = tostring(game.GameId)

    EventIngestService:sendEventDeferred(v1, a1, a2, v2)
end