-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.AuthSessionRefresh
-- Decompile time: 0.99 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1) -- Line: 6; upvalues: UrlBuilder (val)
    return a1(
        UrlBuilder.fromString("auth:v1/session/refresh")(),
        "POST",
        {postBody = ""}
    )
end