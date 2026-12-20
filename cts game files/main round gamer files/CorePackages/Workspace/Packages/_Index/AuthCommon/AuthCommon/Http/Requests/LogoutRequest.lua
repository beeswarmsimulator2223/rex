-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.LogoutRequest
-- Decompile time: 0.93 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Url = (require(Parent.Http)).Url
local FFlagEnableLogoutV3 = require(Parent.SharedFlags).FFlagEnableLogoutV3

return function(a1) -- Line: 8; upvalues: FFlagEnableLogoutV3 (val), Url (val)
    return a1(
        if not FFlagEnableLogoutV3 then string.format("%sv1/logout", Url.AUTH_URL) else string.format("%sv3/logout", Url.AUTH_URL),
        "POST",
        {maxRetryCount = 0, postBody = if not FFlagEnableLogoutV3 then "" else "{}"}
    )
end