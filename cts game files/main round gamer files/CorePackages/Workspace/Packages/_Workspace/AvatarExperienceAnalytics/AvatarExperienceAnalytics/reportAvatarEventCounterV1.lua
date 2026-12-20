-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.reportAvatarEventCounterV1
-- Decompile time: 1.49 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local getAvatarEventCounterNameWithPlatform = require(script.Parent.getAvatarEventCounterNameWithPlatform)

return function(a1) -- Line: 5; upvalues: getAvatarEventCounterNameWithPlatform (val), RbxAnalyticsService (val)
    RbxAnalyticsService:ReportCounter(getAvatarEventCounterNameWithPlatform(a1), 1)
end