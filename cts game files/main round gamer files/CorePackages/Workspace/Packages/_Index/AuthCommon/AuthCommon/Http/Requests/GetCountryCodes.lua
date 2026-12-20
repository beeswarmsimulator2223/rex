-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.GetCountryCodes
-- Decompile time: 0.53 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local Url = (require(Parent.Http)).Url
local u17 = (require(Parent.UrlBuilder)).UrlBuilder.new({path = "phone-number-api/v1/phone-prefix-list", base = Url.APIS_URL})

return function(a1) -- Line: 23; upvalues: u17 (val)
    return a1(u17(), "GET")
end