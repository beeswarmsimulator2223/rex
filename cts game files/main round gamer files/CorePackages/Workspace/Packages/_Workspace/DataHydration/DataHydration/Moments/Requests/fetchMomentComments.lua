-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.fetchMomentComments
-- Decompile time: 3.55 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)

require(Parent.MomentsTypes)
require(DataHydration.Moments.MomentsStoreTypes)

local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)
local convertApiCommentToComment = require(DataHydration.Moments.Util.convertApiCommentToComment)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableMomentsCommentReporting = SharedFlags.FFlagEnableMomentsCommentReporting
local FFlagMomentsCommentsListCountRefresh = SharedFlags.FFlagMomentsCommentsListCountRefresh

local function commentsPath(a1) -- Line: 26; types: a1: string
    return (("moment-comments-api/v1/moments/%*/comments"):format(a1))
end

local function decodeCommentsPage(a1)
    -- Line: 30
    -- upvalues: convertApiCommentToComment (val), FFlagMomentsCommentsListCountRefresh (val)
    -- upvalues: FFlagEnableMomentsCommentReporting (val)
    local v1 = {}

    if type(a1) == "table" and type(a1.comments) == "table" then
        local v2

        for i, j in a1.comments do
            v2 = convertApiCommentToComment(j)

            if v2 ~= nil then
                table.insert(v1, v2)
            end
        end
    end

    local v3 = FFlagMomentsCommentsListCountRefresh

    if v3 then
        v3 = false

        if type(a1) == "table" then
            v3 = false

            if type(a1.commentCount) == "number" then
                v3 = false

                if 0 <= a1.commentCount then
                    v3 = type(a1.commentCountIsCapped) == "boolean"
                end
            end
        end
    end

    local v4 = {comments = v1}
    v4.channelId = if not FFlagEnableMomentsCommentReporting or type(a1) ~= "table" then
        nil
    else
        if type(a1.channelId) ~= "string" then
            nil
        else
            if a1.channelId == "" then nil else a1.channelId
    v4.nextCursor = if type(a1) ~= "table" then
        nil
    else
        if type(a1.nextCursor) ~= "string" then nil else a1.nextCursor
    local v5 = false

    if type(a1) == "table" then
        v5 = a1.hasMore == true
    end

    v4.hasMore = v5
    v4.commentCount = if not v3 then nil else a1.commentCount
    v4.commentCountIsCapped = if not v3 then nil else a1.commentCountIsCapped

    return v4
end

return function(a1, a2)
    -- Line: 63
    -- upvalues: constructApiUrl (val), Http (val), HttpClient (val), decodeCommentsPage (val)
    -- types: a1: table
    local v1, v2 = constructApiUrl((("moment-comments-api/v1/moments/%*/comments"):format(a1.feedItemId)))
    local v3 = Http.Url:makeQueryString({cursor = a1.cursor, limit = a1.limit, sort = a1.sort})

    return HttpClient.fetch({
        method = "GET",
        analyticsKey = "moments.get-comments",
        url = if v3 == "" then v1 else ("%*?%*"):format(v1, v3),
        headers = v2,
        network = a2,
        decode = decodeCommentsPage,
    })
end