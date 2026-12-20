-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.fetchGroupActions
-- Decompile time: 1.42 ms

local Parent = (script:FindFirstAncestor("Groups")).Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2) -- Line: 8; upvalues: UrlBuilder (val), HttpService (val); types: a2: number
    local v1 = UrlBuilder.fromString("apis:profile-platform-api/v1/profiles/get")
    local v2 = HttpService:JSONEncode({profileType = "Community", profileId = a2, components = {{component = "Actions"}}})

    return (a1(
        v1(),
        "POST",
        {postBody = v2}
    )):andThen(function(a1) -- Line: 24
        return a1.responseBody
    end)
end