-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Followings.requestUpdateFollowing
-- Decompile time: 2.24 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpService = game:GetService("HttpService")
local HttpRequest = require(Parent.HttpRequest)
local Promise = require(Parent.Promise)
local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local FollowingsUrlBuilder = require(script.Parent.FollowingsUrlBuilder)

return function(a1, a2)
    -- Line: 13
    -- upvalues: getLocalPlayerUserId (val), Promise (val), FollowingsUrlBuilder (val), HttpRequest (val)
    -- upvalues: HttpService (val)
    -- types: a1: string, a2: boolean
    local v1 = getLocalPlayerUserId()

    if v1 and not (v1 <= 0) then
        return HttpRequest.config({
            requestFunction = function(a1, a2, a3) -- Line: 25; upvalues: HttpRequest (upval); types: a1: string, a2: string
                return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
            end,
        })(
            FollowingsUrlBuilder.buildFollowingUpdateUrl(tostring(v1), a1),
            if not a2 then "DELETE" else "POST",
            {postBody = if not a2 then nil else HttpService:JSONEncode({})}
        )
    end

    return Promise.reject({
        ClientError = "Missing or invalid local player ID",
        message = "Cannot update following status: missing or invalid local player ID",
    })
end