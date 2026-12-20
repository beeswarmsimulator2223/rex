-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.dismissPostInsightsCoachmark
-- Decompile time: 1.17 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local MomentsCommon = require(Parent.MomentsCommon)
local firePostInsightsCoachmarkEvent = require(script.Parent.firePostInsightsCoachmarkEvent)
local postInsightsCoachmarkImpressionCache = require(script.Parent.postInsightsCoachmarkImpressionCache)
local EventNames = MomentsCommon.Analytics.EventNames

return function()
    -- Line: 18
    -- upvalues: postInsightsCoachmarkImpressionCache (val), firePostInsightsCoachmarkEvent (val), EventNames (val)
    local v1 = postInsightsCoachmarkImpressionCache.getValue()

    if v1 < 0 then
        return
    end

    postInsightsCoachmarkImpressionCache.dismissValue()

    if v1 > 0 then
        firePostInsightsCoachmarkEvent(EventNames.FTUXTooltipDismissed)
    end
end