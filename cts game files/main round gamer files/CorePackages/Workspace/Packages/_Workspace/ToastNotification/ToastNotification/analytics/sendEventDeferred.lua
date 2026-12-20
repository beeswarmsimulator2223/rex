-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.analytics.sendEventDeferred
-- Decompile time: 1.63 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Parent = script.Parent.Parent.Parent
local getPlatformTarget = require(Parent.Analytics).getPlatformTarget
local Cryo = require(Parent.Cryo)

return function(a1) -- Line: 8; upvalues: RbxAnalyticsService (val), Cryo (val), getPlatformTarget (val)
    local PlaySessionId = RbxAnalyticsService:GetPlaySessionId()
    return function(a1_2, a2, a3)
        -- Line: 11
        -- upvalues: Cryo (upval), PlaySessionId (val), a1 (val), getPlatformTarget (upval)
        -- types: a1_2: string, a2: string, a3: table?
        local v1 = Cryo.Dictionary.join(
            a3 or {},
            {playSessionId = PlaySessionId}
        )
        a1:SendEventDeferred(getPlatformTarget(), a1_2, a2, v1)
    end
end