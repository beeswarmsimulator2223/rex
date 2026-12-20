-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.AccountUpgradeRequest
-- Decompile time: 0.80 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local HttpService = game:GetService("HttpService")

require(Parent.Http)

local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2) -- Line: 27; upvalues: UrlBuilder (val), HttpService (val); types: a2: table
    return a1(
        UrlBuilder.fromString("auth:v1/account/upgrade")(),
        "POST",
        {
            maxRetryCount = 0,
            postBody = HttpService:JSONEncode({
                upgradeType = a2.upgradeType,
                username = a2.username,
                password = if a2.password ~= "" then a2.password else nil,
                birthday = if a2.birthday ~= "" then a2.birthday else nil,
                email = if a2.email ~= "" then a2.email else nil,
                gender = a2.gender,
                agreementIds = a2.agreementIds,
            }),
            headers = {["Content-Type"] = "application/json", Accept = "application/json"},
        }
    )
end