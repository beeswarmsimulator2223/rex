-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getUnifiedPurchaseFlowEligibility
-- Decompile time: 5.20 ms

local AppStorageService = game:GetService("AppStorageService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Promise = require(PurchasePrompt.Promise)
local ProductTypeEnum = (require(PurchasePrompt.types)).ProductTypeEnum
local FFlagShipUnifiedPurchaseInExperience = (require(Parent.SharedFlags)).FFlagShipUnifiedPurchaseInExperience

local function getUnifiedPurchaseFlowIsUserEligibleFromStorage() -- Line: 14; upvalues: AppStorageService (val)
    return AppStorageService:GetItem("UnifiedPurchaseFlowIsUserEligible") == "true"
end

local function getUnifiedPurchaseFlowExpirationTimeSecondsUTCFromStorage()
    -- Line: 19
    -- upvalues: AppStorageService (val)
    return tonumber((AppStorageService:GetItem("UnifiedPurchaseFlowExpirationTimeSecondsUTC"))) or -1
end

local function persistUnifiedPurchaseFlowMetadata(a1, a2)
    -- Line: 24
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
    -- Line: 36
    -- upvalues: ProductTypeEnum (val), Promise (val), FFlagShipUnifiedPurchaseInExperience (val)
    -- upvalues: AppStorageService (val)
    if a2 == ProductTypeEnum.DeveloperSubscription
        or a2 == ProductTypeEnum.VIPServer
        or FFlagShipUnifiedPurchaseInExperience then
        return Promise.resolve(true)
    end

    local u23 = os.time(os.date("!*t"))
    local v1 = tonumber((AppStorageService:GetItem("UnifiedPurchaseFlowExpirationTimeSecondsUTC"))) or -1

    if v1 ~= -1 and u23 < v1 then
        return Promise.resolve(AppStorageService:GetItem("UnifiedPurchaseFlowIsUserEligible") == "true")
    end

    return ((a1.getUnifiedPurchaseFlowUserEligibility()):andThen(
        function(a1) -- Line: 59; upvalues: Promise (upval), u23 (val), AppStorageService (upval)
            if not a1 then
                return Promise.reject(false)
            end

            local unifiedPurchaseFlowMetadata = a1.unifiedPurchaseFlowMetadata
            local isUserEligibleForUnifiedPurchaseFlow = unifiedPurchaseFlowMetadata.isUserEligibleForUnifiedPurchaseFlow
            local v1 = u23 + (unifiedPurchaseFlowMetadata.expiresInSeconds or 0)

            if not isUserEligibleForUnifiedPurchaseFlow then
                AppStorageService:SetItem("UnifiedPurchaseFlowIsUserEligible", "false")
            else
                AppStorageService:SetItem("UnifiedPurchaseFlowIsUserEligible", "true")
            end

            AppStorageService:SetItem("UnifiedPurchaseFlowExpirationTimeSecondsUTC", (tostring(v1)))
            AppStorageService:Flush()

            return Promise.resolve(isUserEligibleForUnifiedPurchaseFlow)
        end,
        function(a1) -- Line: 72; upvalues: Promise (upval)
            return Promise.resolve(false)
        end
    )):catch(function(a1) -- Line: 76; upvalues: Promise (upval)
        return Promise.resolve(false)
    end)
end