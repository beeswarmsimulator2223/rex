-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.fetchUserMoments
-- Decompile time: 3.42 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local SharedFlags = require(Parent.SharedFlags)

require(DataHydration.Moments.MomentsStoreTypes)

local convertApiMomentsToMomentItems = require(DataHydration.Moments.Util.convertApiMomentsToMomentItems)
local extractCommentsByFeedItemId = require(DataHydration.Moments.Util.extractCommentsByFeedItemId)
local extractReactionsByMomentId = require(DataHydration.Moments.Util.extractReactionsByMomentId)
local extractShareInfoByMomentId = require(DataHydration.Moments.Util.extractShareInfoByMomentId)
local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsResolvePublishedPostFeedItem = SharedFlags.FFlagMomentsResolvePublishedPostFeedItem

local function collectExcludedMomentIds(a1) -- Line: 25
    local v1 = table.clone(
        a1.moderatedMomentIds or {}
    )

    for i, j in a1.failedMomentIds or {} do
        table.insert(v1, j)
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 34
    -- upvalues: constructApiUrl (val), Http (val), HttpClient (val), convertApiMomentsToMomentItems (val)
    -- upvalues: extractReactionsByMomentId (val), extractShareInfoByMomentId (val), FFlagMomentsComments (val)
    -- upvalues: extractCommentsByFeedItemId (val), FFlagMomentsResolvePublishedPostFeedItem (val)
    -- upvalues: collectExcludedMomentIds (val)
    -- types: a1: number, a2: string?
    local v1, v2 = constructApiUrl("content-captures-api/v2/moments/get-users-moments")
    return HttpClient.fetch({
        method = "GET",
        analyticsKey = "moments.get-users-moments",
        url = ("%*?%*"):format(
            v1,
            (Http.Url:makeQueryString({count = 18, targetUserId = a1, paginationContext = a2}))
        ),
        headers = v2,
        network = a3,
        decode = function(a1)
            -- Line: 53
            -- upvalues: convertApiMomentsToMomentItems (upval), a2 (val), extractReactionsByMomentId (upval)
            -- upvalues: extractShareInfoByMomentId (upval), FFlagMomentsComments (upval)
            -- upvalues: extractCommentsByFeedItemId (upval), FFlagMomentsResolvePublishedPostFeedItem (upval)
            -- upvalues: collectExcludedMomentIds (upval)
            local items = a1.items
            local v1 = false

            if items ~= nil then
                v1 = #items >= 18
            end

            return {
                moments = convertApiMomentsToMomentItems(items),
                nextCursor = if not v1 then nil else a1.paginationContext or a2,
                reactionsByMomentId = extractReactionsByMomentId(items),
                shareInfoByMomentId = extractShareInfoByMomentId(items),
                commentsByFeedItemId = if not FFlagMomentsComments then nil else extractCommentsByFeedItemId(items),
                excludedMomentIds = if not FFlagMomentsResolvePublishedPostFeedItem then nil else collectExcludedMomentIds(a1),
            }
        end,
    })
end