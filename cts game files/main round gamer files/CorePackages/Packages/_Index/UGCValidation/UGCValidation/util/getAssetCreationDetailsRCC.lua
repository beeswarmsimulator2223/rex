-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getAssetCreationDetailsRCC
-- Decompile time: 1.29 ms

local Parent_2 = script.Parent.Parent
local APIUtil = require(Parent_2.util.APIUtil)
local HttpService = game:GetService("HttpService")
local u20 = string.format("https://apis.%s", (APIUtil.getBaseDomain())) .. "assets/rcc/v1/assets/%s"

return function(a1) -- Line: 15; upvalues: u20 (val), APIUtil (val), HttpService (val); types: a1: string
    local v1, v2 = APIUtil.requestAndRetryGet((string.format(u20, a1)))

    if v1 then
        return true, HttpService:JSONDecode(v2)
    end

    return false, v2
end