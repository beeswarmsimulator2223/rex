-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.BlackbirdUpsellRequestTypeGating
-- Decompile time: 32.00 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local RequestType = require(PurchasePrompt.Enums.RequestType)
local u14 = game:DefineFastString("BlackbirdUpsellHiddenRequestTypes2", "")

local function trim(a1) -- Line: 17; types: a1: string
    return ((a1:gsub("^%s+", "")):gsub("%s+$", ""))
end

local function matchesHiddenRequestTypeList(a1, a2) -- Line: 24; upvalues: RequestType (val); types: a2: string
    if a1 ~= nil and a1 ~= RequestType.None then
        local v1

        if a2 == "" then
            return false
        end

        local v2 = string.lower((tostring(a1)))

        for i in string.gmatch(a2, "[^,]+") do
            v1 = string.lower(((i:gsub("^%s+", "")):gsub("%s+$", "")))

            if v1 ~= "" and v2 == "requesttype." .. v1 then
                return true
            end
        end

        return false
    end

    return false
end

return {
    isRequestTypeHiddenFromBlackbirdUpsell = function(a1) -- Line: 45; upvalues: matchesHiddenRequestTypeList (val), u14 (val)
        return (matchesHiddenRequestTypeList(a1, u14))
    end,
    matchesHiddenRequestTypeList = matchesHiddenRequestTypeList,
}