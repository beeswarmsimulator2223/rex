-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.fetchMomentsByIds
-- Decompile time: 3.09 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local MomentsTypes = require(Parent.MomentsTypes)
local SharedFlags = require(Parent.SharedFlags)

require(DataHydration.Moments.MomentsStoreTypes)

local convertApiMomentsToMomentItems = require(DataHydration.Moments.Util.convertApiMomentsToMomentItems)
local extractCommentsByFeedItemId = require(DataHydration.Moments.Util.extractCommentsByFeedItemId)
local extractReactionsByMomentId = require(DataHydration.Moments.Util.extractReactionsByMomentId)
local extractShareInfoByMomentId = require(DataHydration.Moments.Util.extractShareInfoByMomentId)
local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)
local u52 = game:DefineFastFlag("MomentsFixBatchedGetMomentsQueryParams", false)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local MomentGetIdType = MomentsTypes.Enums.MomentGetIdType
local ShareLinkTargetIdType = MomentsTypes.Enums.ShareLinkTargetIdType

return function(a1, a2, a3)
    -- Line: 29
    -- upvalues: constructApiUrl (val), u52 (val), ShareLinkTargetIdType (val), MomentGetIdType (val), Http (val)
    -- upvalues: HttpClient (val), convertApiMomentsToMomentItems (val), extractReactionsByMomentId (val)
    -- upvalues: extractShareInfoByMomentId (val), FFlagMomentsComments (val), extractCommentsByFeedItemId (val)
    -- types: a1: table, a3: string?
    local v1, v2 = constructApiUrl("content-captures-api/v2/moments/get-moments")
    local v3 = {Ids = table.concat(a1, ",")}

    if u52 then
        v3.Ids = a1
    end

    local FeedItemId = if a3 ~= ShareLinkTargetIdType.FeedItemId then
        MomentGetIdType.MomentId
    else
        MomentGetIdType.FeedItemId
    v3.type = FeedItemId

    return HttpClient.fetch({
        method = "GET",
        analyticsKey = "moments.get-moments",
        url = ("%*?%*"):format(v1, (Http.Url:makeQueryString(v3))),
        headers = v2,
        network = a2,
        decode = function(a1)
            -- Line: 51
            -- upvalues: convertApiMomentsToMomentItems (upval), extractReactionsByMomentId (upval)
            -- upvalues: extractShareInfoByMomentId (upval), FFlagMomentsComments (upval)
            -- upvalues: extractCommentsByFeedItemId (upval)
            return {
                moments = convertApiMomentsToMomentItems(a1.items),
                reactionsByMomentId = extractReactionsByMomentId(a1.items),
                shareInfoByMomentId = extractShareInfoByMomentId(a1.items),
                commentsByFeedItemId = if not FFlagMomentsComments then nil else extractCommentsByFeedItemId(a1.items),
            }
        end,
    })
end