-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.PostCreateLoginCode
-- Decompile time: 0.60 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1) -- Line: 6; upvalues: UrlBuilder (val)
    return a1(
        UrlBuilder.fromString("apis:auth-token-service/v1/login/create")(),
        "POST",
        {postBody = ""}
    )
end