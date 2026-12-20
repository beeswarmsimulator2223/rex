-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Followings.FollowingsUrlBuilder
-- Decompile time: 1.62 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = Http.Url
local v1 = UrlBuilder.new({path = "v1/users/universes/status", base = Url.FOLLOWINGS_URL})
local v2 = UrlBuilder.new({path = "v1/users/universes/", base = Url.FOLLOWINGS_URL})

return {
    buildFollowingStatusUrl = function(a1, a2) -- Line: 14; upvalues: UrlBuilder (val), Url (val); types: a1: string, a2: string
        return UrlBuilder.new({path = "v1/users/{userId}/universes/{universeId}/status", base = Url.FOLLOWINGS_URL})({userId = a1, universeId = a2})
    end,
    buildFollowingUpdateUrl = function(a1, a2) -- Line: 29; upvalues: UrlBuilder (val), Url (val); types: a1: string, a2: string
        return UrlBuilder.new({path = "v1/users/{userId}/universes/{universeId}", base = Url.FOLLOWINGS_URL})({userId = a1, universeId = a2})
    end,
    FOLLOWING_UPDATE_URL = v2,
    FOLLOWING_STATUS_URL = v1,
}