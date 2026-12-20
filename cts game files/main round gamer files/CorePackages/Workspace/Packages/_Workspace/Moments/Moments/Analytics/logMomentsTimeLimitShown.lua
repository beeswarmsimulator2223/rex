-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.logMomentsTimeLimitShown
-- Decompile time: 1.73 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Analytics = require(Parent.MomentsCommon).Analytics
local EventNames = Analytics.EventNames

return function(a1) -- Line: 16; upvalues: Analytics (val), EventNames (val); types: a1: number
    local v1
    Analytics.fireAnalyticsEvent(
        EventNames.MomentsTimeLimitShown,
        {
            limitState = if a1 ~= 0 then "time_up" else "moments_off",
            limitMinutes = tostring((math.floor(a1 / 60))),
        }
    )

    Analytics.reportMomentsTimeLimitShown(v1)
end