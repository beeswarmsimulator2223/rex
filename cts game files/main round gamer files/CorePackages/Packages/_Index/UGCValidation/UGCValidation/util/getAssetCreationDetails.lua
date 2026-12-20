-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getAssetCreationDetails
-- Decompile time: 1.25 ms

local Parent_2 = script.Parent.Parent
local APIUtil = require(Parent_2.util.APIUtil)
local HttpService = game:GetService("HttpService")
local u20 = string.format("https://itemconfiguration.%s", (APIUtil.getBaseDomain()))
    .. "v1/creations/get-asset-details"

return function(a1) -- Line: 13; upvalues: APIUtil (val), u20 (val), HttpService (val)
    local v1, v2 = APIUtil.requestAndRetryPost(
        u20,
        HttpService:JSONEncode({assetIds = a1})
    )

    if v1 then
        return true, HttpService:JSONDecode(v2)
    end

    return false, v2
end