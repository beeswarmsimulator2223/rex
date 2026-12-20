-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Storage.RobloxPlusUnifiedBuyModalBannerImpression
-- Decompile time: 1.82 ms

local AppStorageService = game:GetService("AppStorageService")
local u5 = {}

function u5.canUseAppStorage() -- Line: 16
    return game:GetEngineFeature("RobloxPlusImpressionStorageKey")
end

function u5.getImpressionCount() -- Line: 20; upvalues: u5 (val), AppStorageService (val)
    if not u5.canUseAppStorage() then
        return (1 / 0)
    end

    local success, err = pcall(function() -- Line: 24; upvalues: AppStorageService (upval)
        return AppStorageService:GetItem("RobloxPlusUpsellBannerUnifiedBuyModalImpressionCount")
    end)

    if success and typeof(err) == "string" and err ~= "" then
        return tonumber(err) or 0
    end

    return 0
end

function u5.incrementImpressionCount() -- Line: 33; upvalues: u5 (val), AppStorageService (val)
    if not u5.canUseAppStorage() then
        return
    end

    pcall(function() -- Line: 37; upvalues: u5 (upval), AppStorageService (upval)
        local v1 = (u5.getImpressionCount()) + 1
        AppStorageService:SetItem("RobloxPlusUpsellBannerUnifiedBuyModalImpressionCount", (tostring(v1)))
        AppStorageService:Flush()
    end)
end

return u5