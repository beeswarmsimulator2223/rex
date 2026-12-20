-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PurchasePromptLite.PurchasePromptLite.Utils.getIsUserEligibleForUnifiedPurchaseFlow
-- Decompile time: 2.81 ms

local AppStorageService = game:GetService("AppStorageService")
local Parent = script:FindFirstAncestor("PurchasePromptLite").Parent
local Url = require(Parent.Http).Url
local Promise = require(Parent.Promise)

local function APIGetRobloxSubscriptionMetadata(a1) -- Line: 18; upvalues: Promise (val), Url (val)
    if a1 == nil then
        return Promise.reject()
    end

    return (a1(string.format("%sroblox-subscriptions/v1/metadata", Url.APIS_URL), "GET")):andThen(
        function(a1) -- Line: 25; upvalues: Promise (upval)
            return Promise.resolve(a1.responseBody)
        end,
        function(a1) -- Line: 27; upvalues: Promise (upval)
            return Promise.reject(a1)
        end
    )
end

local function getUnifiedPurchaseFlowIsUserEligibleFromStorage() -- Line: 32; upvalues: AppStorageService (val)
    return AppStorageService:GetItem("UnifiedPurchaseFlowIsUserEligible") == "true"
end

local function getUnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage()
    -- Line: 37
    -- upvalues: AppStorageService (val)
    return tonumber((AppStorageService:GetItem("UnifiedPurchaseFlowExpirationTimeSecondsUTC"))) or -1
end

local function persistUnifiedPurchaseFlowMetadata(a1, a2)
    -- Line: 42
    -- upvalues: AppStorageService (val)
    -- types: a1: boolean, a2: number
    if not a1 then
        AppStorageService:SetItem("UnifiedPurchaseFlowIsUserEligible", "false")
    else
        AppStorageService:SetItem("UnifiedPurchaseFlowIsUserEligible", "true")
    end

    AppStorageService:SetItem("UnifiedPurchaseFlowExpirationTimeSecondsUTC", (tostring(a2)))
    AppStorageService:Flush()
end

return function(a1, a2)
    -- Line: 54
    -- upvalues: Promise (val), AppStorageService (val), APIGetRobloxSubscriptionMetadata (val)
    -- types: a2: string?
    if a2 == "DeveloperSubscription" then
        return Promise.resolve(true)
    end

    local u10 = os.time(os.date("!*t"))
    local v1 = tonumber((AppStorageService:GetItem("UnifiedPurchaseFlowExpirationTimeSecondsUTC"))) or -1

    if v1 ~= -1 and u10 < v1 then
        return Promise.resolve(AppStorageService:GetItem("UnifiedPurchaseFlowIsUserEligible") == "true")
    end

    return ((APIGetRobloxSubscriptionMetadata(a1)):andThen(function(a1)
        -- Line: 69
        -- upvalues: u10 (val), AppStorageService (upval), Promise (upval)
        -- types: a1: table
        local unifiedPurchaseFlowMetadata = a1.unifiedPurchaseFlowMetadata
        local isUserEligibleForUnifiedPurchaseFlow = unifiedPurchaseFlowMetadata.isUserEligibleForUnifiedPurchaseFlow
        local v1 = u10 + (unifiedPurchaseFlowMetadata.expiresInSeconds or 0)

        if not isUserEligibleForUnifiedPurchaseFlow then
            AppStorageService:SetItem("UnifiedPurchaseFlowIsUserEligible", "false")
        else
            AppStorageService:SetItem("UnifiedPurchaseFlowIsUserEligible", "true")
        end

        AppStorageService:SetItem("UnifiedPurchaseFlowExpirationTimeSecondsUTC", (tostring(v1)))
        AppStorageService:Flush()

        return Promise.resolve(isUserEligibleForUnifiedPurchaseFlow)
    end)):catch(function(a1) -- Line: 78; upvalues: Promise (upval)
        return Promise.resolve(false)
    end)
end