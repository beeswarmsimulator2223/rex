-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Analytics.makeProfileTileFields
-- Decompile time: 6.02 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.DataHydration.MomentsStoreTypes)

local function buildTileFields(a1, a2, a3, a4, a5)
    -- Line: 50
    -- upvalues: MomentsCommon (val)
    -- types: a2: string, a3: string, a4: number, a5: string?
    local recommendationMetadata = a1.recommendationMetadata
    local feedItemId = if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId

    if feedItemId ~= nil and feedItemId ~= "" then
        local v1 = {
            surface = "profile",
            parentEntity = a3,
            surfaceId = a2,
            feedItemId = feedItemId,
            tileIndex = tostring(a4),
        }

        if a5 ~= nil then
            v1.interactionType = a5
        end

        return v1
    end

    local v2 = {entry = "profile", parentEntity = a3}
    MomentsCommon.Analytics.reportMomentSkip("tile", if feedItemId ~= nil then "empty" else "nil", v2)

    return nil
end

return {
    INTERACTION_OPEN = "open",
    makeProfileTileImpressionFields = function(a1, a2, a3, a4) -- Line: 85; upvalues: buildTileFields (val); types: a2: string, a3: string, a4: number
        return (buildTileFields(a1, a2, a3, a4, nil))
    end,
    makeProfileTileInteractionFields = function(a1, a2, a3, a4) -- Line: 96; upvalues: buildTileFields (val); types: a2: string, a3: string, a4: number
        return (buildTileFields(a1, a2, a3, a4, "open"))
    end,
}