-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Analytics.DefaultAnalyticsService.setupSetRbxEventStream
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("SocialLuaAnalytics")).Parent
local getPlatformTarget = require(Parent.Analytics).getPlatformTarget

return function(a1) -- Line: 6; upvalues: getPlatformTarget (val)
    return function(a1_2, a2, a3, a4)
        -- Line: 7
        -- upvalues: a1 (val), getPlatformTarget (upval)
        -- types: a2: string, a3: string, a4: table?
        a1:setRBXEventStream(getPlatformTarget(), a2, a3, a4)
    end
end