-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.PostPasswordValid
-- Decompile time: 0.97 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2, a3) -- Line: 10; upvalues: UrlBuilder (val), HttpService (val)
    assert(type(a2) == "string", "invalid username")
    assert(type(a3) == "string", "invalid password")

    return a1(
        UrlBuilder.fromString("auth:v2/passwords/validate")(),
        "POST",
        {postBody = HttpService:JSONEncode({username = a2, password = a3})}
    )
end