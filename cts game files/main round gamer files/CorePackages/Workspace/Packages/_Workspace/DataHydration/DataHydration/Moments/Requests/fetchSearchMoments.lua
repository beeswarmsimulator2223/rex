-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.fetchSearchMoments
-- Decompile time: 1.84 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local SharedFlags = require(Parent.SharedFlags)
local extractCommentsByFeedItemId = require(DataHydration.Moments.Util.extractCommentsByFeedItemId)

require(DataHydration.Moments.MomentsStoreTypes)

local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)
local convertApiMomentsToMomentItems = require(DataHydration.Moments.Util.convertApiMomentsToMomentItems)
local extractReactionsByMomentId = require(DataHydration.Moments.Util.extractReactionsByMomentId)
local extractShareInfoByMomentId = require(DataHydration.Moments.Util.extractShareInfoByMomentId)

return function(a1, a2, a3)
    -- Line: 18
    -- upvalues: constructApiUrl (val), Http (val), HttpService (val), HttpClient (val)
    -- upvalues: convertApiMomentsToMomentItems (val), extractReactionsByMomentId (val)
    -- upvalues: extractShareInfoByMomentId (val), SharedFlags (val), extractCommentsByFeedItemId (val)
    -- types: a1: string, a2: string?
    local v1, v2 = constructApiUrl("content-captures-api/v2/moments/search-moments")
    return HttpClient.fetch({
        method = "GET",
        analyticsKey = "moments.search-moments",
        url = ("%*?%*"):format(
            v1,
            (Http.Url:makeQueryString({
                q = HttpService:UrlEncode(a1),
                paginationContext = if not a2 then nil else HttpService:UrlEncode(a2),
            }))
        ),
        headers = v2,
        network = a3,
        decode = function(a1)
            -- Line: 35
            -- upvalues: convertApiMomentsToMomentItems (upval), extractReactionsByMomentId (upval)
            -- upvalues: extractShareInfoByMomentId (upval), SharedFlags (upval), extractCommentsByFeedItemId (upval)
            return {
                moments = convertApiMomentsToMomentItems(a1.items),
                nextCursor = if a1.paginationContext == "" then nil else a1.paginationContext,
                reactionsByMomentId = extractReactionsByMomentId(a1.items),
                shareInfoByMomentId = extractShareInfoByMomentId(a1.items),
                commentsByFeedItemId = if not SharedFlags.FFlagMomentsComments then
                    nil
                else
                    extractCommentsByFeedItemId(a1.items),
            }
        end,
    })
end