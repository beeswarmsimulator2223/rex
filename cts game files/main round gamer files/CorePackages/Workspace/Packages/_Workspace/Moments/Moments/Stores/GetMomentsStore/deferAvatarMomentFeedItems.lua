-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore.deferAvatarMomentFeedItems
-- Decompile time: 7.47 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Signals = require(Parent.Signals)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.DataHydration.MomentsStoreTypes)
require(Moments.Components.Feed.FeedTypes)

local AvatarMomentPostHydration = require(script.Parent.AvatarMomentPostHydration)
local Analytics = MomentsCommon.Analytics
local getAvatarPostPayload = AvatarMomentPostHydration.getAvatarPostPayload
local classifyPost = AvatarMomentPostHydration.classifyPost

local function hydrateAvatarMomentFeedItemFromPost(a1, a2, a3)
    -- Line: 23
    -- upvalues: getAvatarPostPayload (val), classifyPost (val), Analytics (val)
    -- types: a3: number
    local u3 = "extractAvatarPostPayload"
    local success, err = pcall(function()
        -- Line: 29
        -- upvalues: getAvatarPostPayload (upval), a2 (val), u3 (ref), classifyPost (upval), a1 (val)
        local v1, v2 = getAvatarPostPayload(a2)

        if v1 == nil then
            u3 = "findInlineScene"
            return nil
        end

        if v2 == nil then
            u3 = "findOutfitAnnotation"
            return nil
        end

        u3 = "classifyAvatarPost"

        return classifyPost(a1, a2, v1, v2)
    end)

    if success and err ~= nil then
        return err
    end

    Analytics.fireAnalyticsEvent(
        Analytics.EventNames.AvatarMomentLoadFailed,
        {
            stage = u3,
            momentId = a1.moment.momentId,
            feedItemId = a1.moment.recommendationMetadata.feedItemId,
            postAssetId = tostring(a3),
        }
    )

    return nil
end

return function(a1, a2)
    -- Line: 54
    -- upvalues: Analytics (val), Signals (val), hydrateAvatarMomentFeedItemFromPost (val)
    -- types: a1: table
    local postAsset, v1, v2
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if j.kind == "moment" then
            postAsset = j.moment.postAsset

            if postAsset ~= nil and postAsset.isAvatar == true then
                local postAssetId = postAsset.postAssetId

                if typeof(postAssetId) ~= "number" then
                    Analytics.fireAnalyticsEvent(
                        Analytics.EventNames.AvatarMomentLoadFailed,
                        {
                            stage = "validatePostAssetId",
                            momentId = j.moment.momentId,
                            feedItemId = j.moment.recommendationMetadata.feedItemId,
                        }
                    )
                elseif not (postAssetId <= 0) then
                    local u21 = {}
                    local u22 = nil
                    local u23 = u21
                    local u27 = a2.getCachedPostAsset(postAssetId)
                    u31, u32 = Signals.createSignal(false)
                    local u33 = false

                    local function reportLoadFailure()
                        -- Line: 79
                        -- upvalues: u33 (ref), Analytics (upval), j (val), postAssetId (val)
                        if u33 then
                            return
                        end

                        u33 = true
                        Analytics.fireAnalyticsEvent(
                            Analytics.EventNames.AvatarMomentLoadFailed,
                            {
                                stage = "loadPostAsset",
                                momentId = j.moment.momentId,
                                feedItemId = j.moment.recommendationMetadata.feedItemId,
                                postAssetId = tostring(postAssetId),
                            }
                        )
                    end

                    v1 = Signals.createComputed(function(a1)
                        -- Line: 91
                        -- upvalues: u31 (val), u27 (val), reportLoadFailure (val), u21 (val), u22 (ref), u23 (ref)
                        -- upvalues: hydrateAvatarMomentFeedItemFromPost (upval), j (val), postAssetId (val)
                        if not u31(a1) or u27.status(a1) == "NotReady" then
                            return nil
                        end

                        local v1 = u27.data(a1)

                        if v1 == nil then
                            reportLoadFailure()
                            return u21
                        end

                        if v1 ~= u22 then
                            u22 = v1
                            u23 = {item = hydrateAvatarMomentFeedItemFromPost(j, v1, postAssetId)}
                        end

                        return u23
                    end)
                    v2 = {
                        kind = "avatarMoment",
                        moment = j.moment,
                        deferred = {
                            startLoading = function() -- Line: 112; upvalues: u31 (val), a2 (val), postAssetId (val), u32 (val)
                                if u31(false) then
                                    return
                                end

                                a2.getAndFetchPostAsset(postAssetId)
                                u32(true)
                            end,
                            getLoadResult = v1,
                        },
                    }
                    a1[i] = v2
                else
                    Analytics.fireAnalyticsEvent(
                        Analytics.EventNames.AvatarMomentLoadFailed,
                        {
                            stage = "validatePostAssetId",
                            momentId = j.moment.momentId,
                            feedItemId = j.moment.recommendationMetadata.feedItemId,
                        }
                    )
                end
            end
        end
    end
end