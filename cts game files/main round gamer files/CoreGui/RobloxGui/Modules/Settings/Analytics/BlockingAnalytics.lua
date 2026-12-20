-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Analytics.BlockingAnalytics
-- Decompile time: 1.20 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Cryo = require(CorePackages.Packages.Cryo)
local u19 = {}
u19.__index = u19
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

function u19.new(a1, a2)
    -- Line: 20
    -- upvalues: LocalPlayer (ref), RbxAnalyticsService (val), u19 (val)
    -- types: a1: number?, a2: table?
    local v1 = a1 or LocalPlayer.UserId
    assert(v1, "BlockingAnalytics must be passed the ID of the local user")

    local v2 = {_eventStreamImpl = a2 and a2.EventStream or RbxAnalyticsService, localUserId = v1}
    setmetatable(v2, u19)

    return v2
end

function u19.action(a1, a2, a3, a4) -- Line: 37; upvalues: Cryo (val)
    a1._eventStreamImpl:SendEventDeferred(
        "AccountSettingsApi",
        a2,
        a3,
        (Cryo.Dictionary.join(
            a4 or {},
            {blockerUserId = a1.localUserId}
        ))
    )
end

return u19