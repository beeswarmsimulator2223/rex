-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Http.Requests.PostPhoneUpsellDisplayed
-- Decompile time: 1.03 ms

local Parent = (script:FindFirstAncestor("PhoneUpsell")).Parent
local HttpService = game:GetService("HttpService")
local UrlBuilder = (require(Parent.UrlBuilder)).UrlBuilder

return function(a1, a2, a3, a4, a5)
    -- Line: 7
    -- upvalues: HttpService (val), UrlBuilder (val)
    -- types: a2: string, a3: number, a4: boolean, a5: boolean
    local v1 = HttpService:JSONEncode({layerName = a2, displayTime = a3, userIgnored = a4})
    return a1(
        UrlBuilder.fromString("apis:upsellcard/v1/phone-verification/display-time")(),
        "POST",
        if not a5 then v1 else {postBody = v1}
    )
end