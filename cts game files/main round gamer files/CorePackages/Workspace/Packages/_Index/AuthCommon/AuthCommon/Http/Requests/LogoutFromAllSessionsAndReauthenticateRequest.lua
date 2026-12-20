-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.LogoutFromAllSessionsAndReauthenticateRequest
-- Decompile time: 0.96 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1) -- Line: 8; upvalues: UrlBuilder (val), HttpService (val)
    return a1(
        UrlBuilder.fromString("auth:/v1/logoutfromallsessionsandreauthenticate")(),
        "POST",
        {
            postBody = HttpService:JSONEncode({
                SecureAuthenticationIntent = {clientPublicKey = "", clientEpochTimestamp = "", saiSignature = "", serverNonce = ""},
            }),
        }
    )
end