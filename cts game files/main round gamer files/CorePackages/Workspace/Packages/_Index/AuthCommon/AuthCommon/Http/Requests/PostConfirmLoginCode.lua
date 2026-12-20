-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.PostConfirmLoginCode
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2) -- Line: 7; upvalues: UrlBuilder (val), HttpService (val)
    assert(type(a2) == "string", "invalid login code")
    return a1(
        UrlBuilder.fromString("apis:auth-token-service/v1/login/validateCode")(),
        "POST",
        {postBody = HttpService:JSONEncode({code = a2})}
    )
end