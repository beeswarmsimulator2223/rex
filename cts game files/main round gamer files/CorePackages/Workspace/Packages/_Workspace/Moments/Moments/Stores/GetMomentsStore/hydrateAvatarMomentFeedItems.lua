-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetMomentsStore.hydrateAvatarMomentFeedItems
-- Decompile time: 7.04 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.DataHydration.MomentsStoreTypes)

local MomentsCommon = require(Parent.MomentsCommon)
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed

require(Moments.Components.Feed.FeedTypes)

local AvatarMomentPostHydration = require(script.Parent.AvatarMomentPostHydration)
local Analytics = MomentsCommon.Analytics
local getAvatarPostPayload = AvatarMomentPostHydration.getAvatarPostPayload
local classifyPost = AvatarMomentPostHydration.classifyPost

local function hydrateAvatarMomentFeedItemsImpl(a1, a2)
    -- Line: 26
    -- upvalues: Analytics (val), getAvatarPostPayload (val), classifyPost (val)
    -- types: a1: table
    local err, err_2, postAsset, postAssetId, postAssetId_2, success, success_2, v1
    local v2 = table.clone(a1)
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6, v7 = a1, a2

    for i, j in a1, v4, v5 do
        if j.kind == "moment" then
            postAsset = j.moment.postAsset

            if postAsset ~= nil and postAsset.isAvatar == true then
                postAssetId_2 = postAsset.postAssetId

                if typeof(postAssetId_2) ~= "number" then
                    Analytics.fireAnalyticsEvent(
                        Analytics.EventNames.AvatarMomentLoadFailed,
                        {
                            stage = "validatePostAssetId",
                            momentId = j.moment.momentId,
                            feedItemId = j.moment.recommendationMetadata.feedItemId,
                        }
                    )
                elseif not (postAssetId_2 <= 0) then
                    v2[i] = nil
                    success_2, err_2 = pcall(v7.getAndFetchPostAsset, postAssetId_2)

                    if not success_2 then
                        Analytics.fireAnalyticsEvent(
                            Analytics.EventNames.AvatarMomentLoadFailed,
                            {
                                stage = "fetchPostAsset",
                                momentId = j.moment.momentId,
                                feedItemId = j.moment.recommendationMetadata.feedItemId,
                                postAssetId = tostring(postAssetId_2),
                            }
                        )
                    else
                        v3[i] = {item = j, postAssetId = postAssetId_2, result = err_2}
                    end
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

    v4 = nil
    v5 = nil

    for k, n in v3, v4, v5 do
        local item = n.item
        postAssetId = n.postAssetId
        local result = n.result
        local u56 = "loadPostAsset"
        success, err = pcall(function()
            -- Line: 76
            -- upvalues: result (val), u56 (ref), getAvatarPostPayload (upval), classifyPost (upval), item (val)
            local v1 = result.status(false)

            while v1 == "NotReady" do
                task.wait()

                v1 = result.status(false)
            end

            local v2 = result.data(false)

            if v2 == nil then
                return nil
            end

            u56 = "extractAvatarPostPayload"
            local v3, v4 = getAvatarPostPayload(v2)

            if v3 == nil then
                u56 = "findInlineScene"
                return nil
            end

            if v4 == nil then
                u56 = "findOutfitAnnotation"
                return nil
            end

            u56 = "classifyAvatarPost"

            return classifyPost(item, v2, v3, v4)
        end)

        if not success or err == nil then
            Analytics.fireAnalyticsEvent(
                Analytics.EventNames.AvatarMomentLoadFailed,
                {
                    stage = u56,
                    momentId = item.moment.momentId,
                    feedItemId = item.moment.recommendationMetadata.feedItemId,
                    postAssetId = tostring(postAssetId),
                }
            )
        else
            v2[k] = err
        end
    end

    local v8 = {}
    v4 = #v6

    for m = 1, v4 do
        v1 = v2[m]

        if v1 ~= nil then
            table.insert(v8, v1)
        end
    end

    return v8
end

return function(a1, a2)
    -- Line: 121
    -- upvalues: FFlagMomentsRenderAvatarPostsInFeed (val), hydrateAvatarMomentFeedItemsImpl (val)
    -- types: a1: table
    if FFlagMomentsRenderAvatarPostsInFeed then
        return (hydrateAvatarMomentFeedItemsImpl(a1, a2))
    end

    return a1
end