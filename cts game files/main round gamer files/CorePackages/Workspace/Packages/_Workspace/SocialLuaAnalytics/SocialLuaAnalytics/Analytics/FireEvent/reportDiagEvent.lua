-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.FireEvent.reportDiagEvent
-- Decompile time: 1.82 ms

local SocialLuaAnalytics = script:FindFirstAncestor("SocialLuaAnalytics")
local DiagEventTypes = require(SocialLuaAnalytics.Analytics.Enums).DiagEventTypes
local getPlatformSuffix = require(script.Parent.getPlatformSuffix)

require(script.Parent.Parent.Types)

return function(a1) -- Line: 8; upvalues: getPlatformSuffix (val), DiagEventTypes (val); types: a1: table
    return function(a1_2) -- Line: 12; upvalues: getPlatformSuffix (upval), DiagEventTypes (upval), a1 (val)
        local v1 = ("%*%*"):format(a1_2.name, (getPlatformSuffix(a1_2.platformSpecificity)))

        if a1_2.type == DiagEventTypes.Stats then
            a1:reportStats(v1, a1_2.value)
            return a1_2
        end

        a1:reportCounter(v1, a1_2.value)

        return a1_2
    end
end