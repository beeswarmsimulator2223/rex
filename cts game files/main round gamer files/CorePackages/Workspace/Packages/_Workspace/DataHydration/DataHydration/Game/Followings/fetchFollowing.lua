-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Followings.fetchFollowing
-- Decompile time: 1.43 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpRequest = require(Parent.HttpRequest)
local Promise = require(Parent.Promise)
local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local FollowingsUrlBuilder = require(script.Parent.FollowingsUrlBuilder)

return function(a1)
    -- Line: 12
    -- upvalues: getLocalPlayerUserId (val), Promise (val), FollowingsUrlBuilder (val), HttpRequest (val)
    -- types: a1: string
    local v1 = getLocalPlayerUserId()

    if v1 and not (v1 <= 0) then
        return HttpRequest.config({
            requestFunction = function(a1, a2, a3) -- Line: 24; upvalues: HttpRequest (upval); types: a1: string, a2: string
                return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
            end,
        })(FollowingsUrlBuilder.buildFollowingStatusUrl(tostring(v1), a1), "GET")
    end

    return Promise.reject({
        ClientError = "Missing or invalid local player ID",
        message = "Cannot fetch following status: missing or invalid local player ID",
    })
end