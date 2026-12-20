-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Http.Requests.PostResendPhoneCode
-- Decompile time: 0.92 ms

local Parent = (script:FindFirstAncestor("PhoneUpsell")).Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1) -- Line: 18; upvalues: UrlBuilder (val)
    return a1(
        UrlBuilder.fromString("accountinformation:phone/resend")(),
        "POST",
        {postBody = ""}
    )
end