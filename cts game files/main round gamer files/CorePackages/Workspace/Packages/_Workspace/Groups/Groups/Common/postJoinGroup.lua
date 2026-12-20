-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.postJoinGroup
-- Decompile time: 1.59 ms

local Groups = script:FindFirstAncestor("Groups")
local HttpService = game:GetService("HttpService")
local Parent = Groups.Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = (require(Parent.Http)).Url

return function(a1, a2) -- Line: 9; upvalues: UrlBuilder (val), Url (val), HttpService (val); types: a2: number
    local v1 = UrlBuilder.fromString(Url.GROUPS_URL .. "v1/groups/{id}/users")
    local v2 = HttpService:JSONEncode({})

    return (a1(
        v1({id = tostring(a2)}),
        "POST",
        {postBody = v2}
    )):andThen(function(a1) -- Line: 16
        return a1.responseBody
    end)
end