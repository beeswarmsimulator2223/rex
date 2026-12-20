-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.fetchTrendingMoments
-- Decompile time: 4.65 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local SharedFlags = require(Parent.SharedFlags)

require(DataHydration.Moments.MomentsStoreTypes)

local FFlagArgusUseMockFeedItems = require(DataHydration.Moments.FFlagArgusUseMockFeedItems)
local MockTrendingMoments = require(DataHydration.Moments.MockTrendingMoments)
local convertApiMomentsToMomentItems = require(DataHydration.Moments.Util.convertApiMomentsToMomentItems)
local extractCommentsByFeedItemId = require(DataHydration.Moments.Util.extractCommentsByFeedItemId)
local extractReactionsByMomentId = require(DataHydration.Moments.Util.extractReactionsByMomentId)
local extractShareInfoByMomentId = require(DataHydration.Moments.Util.extractShareInfoByMomentId)
local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local u61 = HttpClient.createMockNetwork({
    fallback = function() -- Line: 28; upvalues: HttpService (val)
        return {statusCode = 200, responseBody = HttpService:JSONEncode({})}
    end,
})

return function(a1, a2, a3, a4)
    -- Line: 35
    -- upvalues: constructApiUrl (val), Http (val), HttpService (val), FFlagArgusUseMockFeedItems (val)
    -- upvalues: HttpClient (val), u61 (val), MockTrendingMoments (val), FFlagMomentsComments (val)
    -- upvalues: convertApiMomentsToMomentItems (val), extractReactionsByMomentId (val)
    -- upvalues: extractShareInfoByMomentId (val), extractCommentsByFeedItemId (val)
    -- types: a1: string, a2: string?, a4: table?
    local v1, v2 = constructApiUrl("content-captures-api/v2/moments/get-moment-recommendations")
    local v3 = ("%*?%*"):format(
        v1,
        (Http.Url:makeQueryString({
            momentsSessionId = a1,
            paginationContext = a2,
            signals = if not a4 then nil else HttpService:JSONEncode(a4),
        }))
    )
    local u31 = FFlagArgusUseMockFeedItems()

    return HttpClient.fetch({
        method = "GET",
        analyticsKey = "moments.get-moment-recommendations",
        url = v3,
        headers = v2,
        network = if not u31 then a3 else u61,
        decode = function(a1)
            -- Line: 56
            -- upvalues: u31 (val), MockTrendingMoments (upval), FFlagMomentsComments (upval)
            -- upvalues: convertApiMomentsToMomentItems (upval), a2 (val), extractReactionsByMomentId (upval)
            -- upvalues: extractShareInfoByMomentId (upval), extractCommentsByFeedItemId (upval)
            if u31 then
                return {
                    moments = MockTrendingMoments,
                    reactionsByMomentId = {},
                    shareInfoByMomentId = {},
                    commentsByFeedItemId = if not FFlagMomentsComments then nil else {},
                }
            end

            local v1 = {moments = convertApiMomentsToMomentItems(a1.items)}
            local paginationContext = a1.paginationContext or a2
            v1.nextCursor = paginationContext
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