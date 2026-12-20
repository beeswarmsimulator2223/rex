-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Http.Requests.PostSetPhone
-- Decompile time: 1.50 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("PhoneUpsell")).Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1, a2, a3, a4, a5) -- Line: 19; upvalues: UrlBuilder (val), HttpService (val)
    assert(type(a2) == "string", "invalid country code in set phone number")
    assert(type(a3) == "string", "invalid prefix in set phone number")
    assert(type(a4) == "string", "invalid phone number in set phone number")

    local v1 = true

    if type(a5) ~= "string" then
        v1 = a5 == nil
    end

    assert(v1, "invalid password in set phone number")

    return a1(
        UrlBuilder.fromString("accountinformation:phone")(),
        "POST",
        {
            postBody = HttpService:JSONEncode({password = a5, countryCode = a2, prefix = a3, phone = a4}),
        }
    )
end