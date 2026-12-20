-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.LogoutAllLoggedInUsersRequest
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2) -- Line: 8; upvalues: UrlBuilder (val), HttpService (val)
    return a1(
        UrlBuilder.fromString("apis:account-switcher/v1/logoutAllLoggedInUsers")(),
        "POST",
        {postBody = HttpService:JSONEncode({encrypted_users_data_blob = a2})}
    )
end