-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.deleteMomentCommentReaction
-- Decompile time: 1.32 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)

require(Parent.MomentsTypes)
require(DataHydration.Moments.MomentsStoreTypes)

local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)
local isCanonicalNonzeroUuid = require(DataHydration.Moments.Util.isCanonicalNonzeroUuid)

local function reactionPath(a1, a2) -- Line: 14; types: a1: string, a2: string
    return (("moment-comments-api/v1/moments/%*/comments/%*/reactions"):format(a1, a2))
end

return function(a1, a2, a3, a4, a5)
    -- Line: 18
    -- upvalues: isCanonicalNonzeroUuid (val), constructApiUrl (val), HttpClient (val)
    -- types: a1: string, a2: string, a3: string
    assert(isCanonicalNonzeroUuid(a1), "deleteMomentCommentReaction: feedItemId must be a canonical nonzero UUID")
    assert(isCanonicalNonzeroUuid(a2), "deleteMomentCommentReaction: commentId must be a canonical nonzero UUID")
    assert(isCanonicalNonzeroUuid(a3), "deleteMomentCommentReaction: emoteId must be a canonical nonzero UUID")

    local v1, v2 = constructApiUrl((("moment-comments-api/v1/moments/%*/comments/%*/reactions"):format(a1, a2)))

    return HttpClient.fetch({
        method = "DELETE",
        analyticsKey = "moments.delete-comment-reaction",
        retry = false,
        url = v1,
        headers = v2,
        body = {reactionType = "thumbsup", emoteId = a3},
        network = a4,
        statusCodeActions = a5,
        decode = function(a1) -- Line: 46
            return nil
        end,
    })
end