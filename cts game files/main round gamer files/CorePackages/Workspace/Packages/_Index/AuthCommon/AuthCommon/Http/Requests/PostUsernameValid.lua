-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.PostUsernameValid
-- Decompile time: 0.74 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local HttpService = game:GetService("HttpService")
local Parent = AuthCommon.Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UsernameValidationContext = require(AuthCommon.Enums.UsernameValidationContext)

return function(a1, a2, a3, a4)
    -- Line: 12
    -- upvalues: UsernameValidationContext (val), UrlBuilder (val), HttpService (val)
    if not a4 then
        a4 = UsernameValidationContext.Unknown
    end

    assert(type(a2) == "string", "invalid username")
    assert(type(a3) == "string", "invalid birthday")

    return a1(
        UrlBuilder.fromString("auth:v2/usernames/validate")(),
        "POST",
        {postBody = HttpService:JSONEncode({username = a2, birthday = a3, context = a4})}
    )
end