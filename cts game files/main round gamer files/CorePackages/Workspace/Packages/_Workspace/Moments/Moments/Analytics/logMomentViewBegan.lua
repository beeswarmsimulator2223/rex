-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.logMomentViewBegan
-- Decompile time: 1.25 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local makeMomentViewBeganFields = require(script.Parent.makeMomentViewBeganFields)
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames

return function(a1, a2, a3, a4)
    -- Line: 15
    -- upvalues: Analytics (val), makeMomentViewBeganFields (val), EventNames (val)
    -- types: a2: string, a3: string?, a4: boolean?
    Analytics.reportMomentsViewBegan(a2)

    local v1 = makeMomentViewBeganFields(a1, a2, a3, a4)

    if v1 ~= nil then
        Analytics.fireAnalyticsEvent(EventNames.MomentViewBegan, v1)
    end
end