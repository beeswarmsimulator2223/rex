-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Requests.deleteMomentComment
-- Decompile time: 1.55 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local FFlagMomentsDeleteCommentDisableRetry = require(DataHydration.Moments.FFlagMomentsDeleteCommentDisableRetry)

require(DataHydration.Moments.MomentsStoreTypes)

local constructApiUrl = require(DataHydration.Moments.Util.constructApiUrl)

local function commentPath(a1, a2) -- Line: 12; types: a1: string, a2: string
    return (("moment-comments-api/v1/moments/%*/comments/%*"):format(a1, a2))
end

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: constructApiUrl (val), HttpClient (val), FFlagMomentsDeleteCommentDisableRetry (val)
    -- types: a1: string, a2: string
    local v1, v2 = constructApiUrl((("moment-comments-api/v1/moments/%*/comments/%*"):format(a1, a2)))
    return HttpClient.fetch({
        method = "DELETE",
        analyticsKey = "moments.delete-comment",
        url = v1,
        headers = v2,
        network = a3,
        retry = if not FFlagMomentsDeleteCommentDisableRetry then nil else false,
        decode = function(a1) -- Line: 26
            return nil
        end,
    })
end