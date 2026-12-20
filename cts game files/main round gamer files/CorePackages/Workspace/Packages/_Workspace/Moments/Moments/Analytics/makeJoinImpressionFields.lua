-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.makeJoinImpressionFields
-- Decompile time: 1.59 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

return function(a1, a2) -- Line: 33; upvalues: MomentsCommon (val); types: a2: string
    local recommendationMetadata = a1.recommendationMetadata
    local feedItemId = if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId

    if feedItemId ~= nil and feedItemId ~= "" then
        local v1 = {
            surface = "feed_cta",
            feedItemId = feedItemId,
            feedSessionId = recommendationMetadata.tracingId or "",
            source = a2,
        }
        local universeId = a1.metadata.universeId

        if universeId ~= nil and universeId > 0 then
            v1.destinationUniverseId = tostring(universeId)
        end

        return v1
    end

    local v2 = {entry = a2}
    MomentsCommon.Analytics.reportMomentSkip("join_impression", if feedItemId ~= nil then "empty" else "nil", v2)

    return nil
end