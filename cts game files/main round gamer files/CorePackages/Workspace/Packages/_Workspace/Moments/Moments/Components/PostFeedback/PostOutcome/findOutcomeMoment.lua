-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostOutcome.findOutcomeMoment
-- Decompile time: 3.30 ms

local v1, v2
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsTypes = require(Parent.MomentsTypes)
local fetchMomentsByIds = require(Moments.Stores.GetMomentsStore.fetchMomentsByIds)
local shouldShowMomentInFeed = require(Moments.Stores.GetMomentsStore.shouldShowMomentInFeed)
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

local function fetchOnce(a1, a2)
    -- Line: 18
    -- upvalues: fetchMomentsByIds (val), ShareLinkTargetIdType (val), shouldShowMomentInFeed (val)
    -- types: a1: string, a2: number
    local success, err = pcall(function()
        -- Line: 19
        -- upvalues: fetchMomentsByIds (upval), a1 (val), ShareLinkTargetIdType (upval)
        return fetchMomentsByIds(
            {a1},
            ShareLinkTargetIdType.FeedItemId
        ):expect()
    end)

    if success and type(err) == "table" and type(err.moments) == "table" then
        local recommendationMetadata
        local v1 = string.lower(a1)

        for i, j in err.moments do
            recommendationMetadata = j.recommendationMetadata

            if recommendationMetadata ~= nil
                and type(recommendationMetadata.feedItemId) == "string"
                and string.lower(recommendationMetadata.feedItemId) == v1
                and j.creatorId == a2
                and shouldShowMomentInFeed(j) then
                return j
            end
        end

        return nil
    end

    return nil
end

return function(a1, a2) -- Line: 42; upvalues: fetchOnce (val); types: a1: string, a2: number
    local v1

    for i = 1, 3 do
        if i > 1 then
            task.wait(2)
        end

        v1 = fetchOnce(v2, v3)

        if v1 ~= nil then
            return v1
        end
    end

    return nil
end