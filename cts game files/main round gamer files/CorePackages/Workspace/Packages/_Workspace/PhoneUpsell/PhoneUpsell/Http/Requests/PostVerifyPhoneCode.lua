-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Http.Requests.PostVerifyPhoneCode
-- Decompile time: 1.01 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("PhoneUpsell")).Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2) -- Line: 19; upvalues: UrlBuilder (val), HttpService (val)
    assert(type(a2) == "string", "invalid code in verify phone code")
    assert(not string.match(a2, "%D"), "invalid code in verify phone code")

    return a1(
        UrlBuilder.fromString("accountinformation:phone/verify")(),
        "POST",
        {postBody = HttpService:JSONEncode({code = a2})}
    )
end