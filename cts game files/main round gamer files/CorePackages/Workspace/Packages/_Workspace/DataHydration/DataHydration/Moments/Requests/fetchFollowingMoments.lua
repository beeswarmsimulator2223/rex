-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.fetchFollowingMoments
-- Decompile time: 2.60 ms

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

return function(a1, a2)
    -- Line: 23
    -- upvalues: constructApiUrl (val), Http (val), HttpClient (val), convertApiMomentsToMomentItems (val)
    -- upvalues: extractReactionsByMomentId (val), extractShareInfoByMomentId (val), FFlagMomentsComments (val)
    -- upvalues: extractCommentsByFeedItemId (val)
    -- types: a1: string?
    local v1, v2 = constructApiUrl("content-captures-api/v2/moments/get-following-moments")
    local v3 = Http.Url:makeQueryString({paginationContext = a1})

    return HttpClient.fetch({
        method = "GET",
        analyticsKey = "moments.get-following-moments",
        url = if v3 == "" then v1 else ("%*?%*"):format(v1, v3),
        headers = v2,
        network = a2,
        decode = function(a1)
            -- Line: 36
            -- upvalues: convertApiMomentsToMomentItems (upval), extractReactionsByMomentId (upval)
            -- upvalues: extractShareInfoByMomentId (upval), FFlagMomentsComments (upval)
            -- upvalues: extractCommentsByFeedItemId (upval)
            local paginationContext = a1.paginationContext
            local v1 = {moments = convertApiMomentsToMomentItems(a1.items)}
            v1.nextCursor = if paginationContext == nil then
                nil
            else
                if paginationContext == "" then nil else paginationContext
            v1.reactionsByMomentId = extractReactionsByMomentId(a1.items)
            v1.shareInfoByMomentId = extractShareInfoByMomentId(a1.items)
            v1.commentsByFeedItemId = if not FFlagMomentsComments then
                nil
            else
                extractCommentsByFeedItemId(a1.items)

            return v1
        end,
    })
end