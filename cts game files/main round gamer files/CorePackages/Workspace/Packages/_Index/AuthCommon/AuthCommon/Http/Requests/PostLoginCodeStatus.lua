-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.PostLoginCodeStatus
-- Decompile time: 0.98 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Promise = require(Parent.Promise)

return function(a1, a2, a3) -- Line: 8; upvalues: UrlBuilder (val), HttpService (val), Promise (val)
    if type(a2) == "string" and type(a3) == "string" then
        return a1(
            UrlBuilder.fromString("apis:auth-token-service/v1/login/status")(),
            "POST",
            {postBody = HttpService:JSONEncode({code = a2, privateKey = a3})}
        )
    end

    if type(a2) ~= "string" then
        return Promise.reject("invalid login code")
    end

    return Promise.reject("invalid private key")
end