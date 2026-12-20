-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.reportAvatarEventCounterNoAnalyticsArgument
-- Decompile time: 1.56 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local getAvatarEventCounterNameWithPlatform = require(script.Parent.getAvatarEventCounterNameWithPlatform)

return function(a1)
    -- Line: 4
    -- upvalues: RbxAnalyticsService (val), getAvatarEventCounterNameWithPlatform (val)
    -- types: a1: string
    if not a1 then
        RbxAnalyticsService:ReportCounter("AvatarExperienceCounterMiss", 1)
        return
    end

    RbxAnalyticsService:ReportCounter(getAvatarEventCounterNameWithPlatform(a1), 1)
end