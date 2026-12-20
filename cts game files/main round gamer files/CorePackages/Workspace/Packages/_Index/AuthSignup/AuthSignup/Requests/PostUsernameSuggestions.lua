-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Requests.PostUsernameSuggestions
-- Decompile time: 0.90 ms

local Parent = (script:FindFirstAncestor("AuthSignup")).Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2, a3) -- Line: 12; upvalues: UrlBuilder (val), HttpService (val)
    assert(type(a2) == "string", "invalid username")
    assert(type(a3) == "string", "invalid birthday")

    return a1(
        UrlBuilder.fromString("auth:v1/validators/username")(),
        "POST",
        {maxRetryCount = 0, postBody = HttpService:JSONEncode({username = a2, birthday = a3})}
    )
end