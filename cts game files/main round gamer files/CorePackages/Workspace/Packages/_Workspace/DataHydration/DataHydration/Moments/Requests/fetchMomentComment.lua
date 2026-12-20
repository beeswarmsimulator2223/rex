-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.fetchMomentComment
-- Decompile time: 0.75 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)

require(Parent.MomentsTypes)
require(DataHydration.Moments.MomentsStoreTypes)

local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)
local convertApiCommentToComment = require(DataHydration.Moments.Util.convertApiCommentToComment)

local function commentPath(a1, a2) -- Line: 16; types: a1: string, a2: string
    return (("moment-comments-api/v1/moments/%*/comments/%*"):format(a1, a2))
end

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: constructApiUrl (val), HttpClient (val), convertApiCommentToComment (val)
    -- types: a1: string, a2: string
    local v1, v2 = constructApiUrl((("moment-comments-api/v1/moments/%*/comments/%*"):format(a1, a2)))
    return HttpClient.fetch({
        method = "GET",
        analyticsKey = "moments.get-comment",
        url = v1,
        headers = v2,
        network = a3,
        decode = function(a1) -- Line: 29; upvalues: convertApiCommentToComment (upval)
            return convertApiCommentToComment(a1)
        end,
    })
end