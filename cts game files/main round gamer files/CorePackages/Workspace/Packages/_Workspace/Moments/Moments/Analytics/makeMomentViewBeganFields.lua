-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.makeMomentViewBeganFields
-- Decompile time: 6.51 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local MomentsGetPostAssetStore = require(Parent.DataHydration.MomentsGetPostAssetStore)
local GetFFlagMomentsRenderPostAssets = require(Parent.MomentsCommon.GetFFlagMomentsRenderPostAssets)
local FFlagMomentsAvatarLookTryOn = require(Parent.SharedFlags).FFlagMomentsAvatarLookTryOn
local FFlagMomentsImpressionPrimaryEntity = require(Moments.Flags.FFlagMomentsImpressionPrimaryEntity)
local deriveMomentFromPost = require(Moments.Utils.deriveMomentFromPost)
local u33 = {[Enum.CaptureType.Video] = 1, [Enum.CaptureType.Screenshot] = 2}

local function resolveTryOnOutfitId(a1, a2)
    -- Line: 40
    -- upvalues: FFlagMomentsAvatarLookTryOn (val), GetFFlagMomentsRenderPostAssets (val)
    -- upvalues: MomentsGetPostAssetStore (val), deriveMomentFromPost (val)
    -- types: a2: boolean
    if FFlagMomentsAvatarLookTryOn and a2 then
        if a1.metadata.outfitId ~= nil then
            return a1.metadata.outfitId
        end

        local postAssetId = if a1.postAsset == nil then nil else a1.postAsset.postAssetId

        if GetFFlagMomentsRenderPostAssets() and postAssetId ~= nil and not (postAssetId <= 0) then
            local v1 = MomentsGetPostAssetStore(false).getCachedPostAsset(postAssetId).data(false)

            if v1 == nil then
                return nil
            end

            local v2 = deriveMomentFromPost(a1, v1)

            if v2 ~= nil then
                return v2.metadata.outfitId or 0
            end

            return 0
        end

        return 0
    end

    return 0
end

return function(a1, a2, a3, a4)
    -- Line: 69
    -- upvalues: MomentsCommon (val), FFlagMomentsImpressionPrimaryEntity (val), resolveTryOnOutfitId (val), u33 (val)
    -- types: a2: string, a3: string?, a4: boolean?
    local recommendationMetadata = a1.recommendationMetadata
    local feedItemId = recommendationMetadata.feedItemId

    if feedItemId ~= nil and feedItemId ~= "" then
        local v1 = {
            viewMode = "vertical",
            momentId = a1.momentId,
            feedItemId = feedItemId,
            feedSessionId = recommendationMetadata.tracingId or "",
            source = a2,
        }
        local universeId = a1.metadata.universeId

        if universeId ~= nil and universeId > 0 then
            v1.destinationUniverseId = tostring(universeId)
        end

        if FFlagMomentsImpressionPrimaryEntity then
            local v2
            local v3 = resolveTryOnOutfitId(a1, a4 == true)

            if v3 == nil then
                if v3 ~= nil then
                    v2 = u33[a1.metadata.captureType]

                    if v2 ~= nil then
                        v1.primaryEntityType = tostring(v2)
                    end

                    if universeId ~= nil and universeId > 0 then
                        v1.primaryCtaEntityId = tostring(universeId)
                    end
                end
            elseif v3 > 0 then
                v1.primaryEntityType = tostring(3)
                v1.primaryCtaEntityId = tostring(v3)
            elseif v3 ~= nil then
                v2 = u33[a1.metadata.captureType]

                if v2 ~= nil then
                    v1.primaryEntityType = tostring(v2)
                end

                if universeId ~= nil and universeId > 0 then
                    v1.primaryCtaEntityId = tostring(universeId)
                end
            end
        end

        if a3 ~= nil then
            v1.viewId = a3
        end

        return v1
    end

    local v4 = {entry = a2}
    MomentsCommon.Analytics.reportMomentSkip("impression", if feedItemId ~= nil then "empty" else "nil", v4)

    return nil
end