-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.GetUserByIdRequest
-- Decompile time: 0.64 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Url = require(Parent.Http).Url

require(Parent.Http)

local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2) -- Line: 33; upvalues: UrlBuilder (val), Url (val); types: a2: string
    return a1(
        UrlBuilder.new({base = Url.USERS_URL, path = ("users/%*"):format(a2)})(),
        "GET"
    )
end