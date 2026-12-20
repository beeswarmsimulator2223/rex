-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Analytics.fireAnalyticsEvent
-- Decompile time: 0.62 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local hostAnalyticsListener = require(MomentsCreation.Analytics.hostAnalyticsListener)
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent

return function(a1, a2) -- Line: 25; upvalues: fireAnalyticsEvent (val), hostAnalyticsListener (val)
    fireAnalyticsEvent(a1, a2)

    local v1 = hostAnalyticsListener.get()

    if v1 ~= nil then
        v1(a1, a2)
    end
end