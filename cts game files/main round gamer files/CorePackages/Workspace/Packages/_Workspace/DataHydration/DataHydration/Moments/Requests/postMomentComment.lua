-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.postMomentComment
-- Decompile time: 1.32 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)

require(Parent.MomentsTypes)
require(DataHydration.Moments.MomentsStoreTypes)

local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)
local convertApiCommentToComment = require(DataHydration.Moments.Util.convertApiCommentToComment)

local function commentsPath(a1) -- Line: 16; types: a1: string
    return (("moment-comments-api/v1/moments/%*/comments"):format(a1))
end

return function(a1, a2, a3, a4)
    -- Line: 20
    -- upvalues: constructApiUrl (val), HttpClient (val), convertApiCommentToComment (val)
    -- types: a1: string
    local v1, v2 = constructApiUrl((("moment-comments-api/v1/moments/%*/comments"):format(a1)))
    return HttpClient.fetch({
        method = "POST",
        analyticsKey = "moments.post-comment",
        url = v1,
        headers = v2,
        body = a2,
        network = a3,
        statusCodeActions = a4,
        decode = function(a1) -- Line: 36; upvalues: convertApiCommentToComment (upval)
            local v1 = convertApiCommentToComment(a1)
            assert(v1 ~= nil, "postMomentComment: response was not a Comment")

            return v1
        end,
    })
end