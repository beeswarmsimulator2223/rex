-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.trackInExperiencePurchaseStart
-- Decompile time: 3.05 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchasePromptLite = require(Parent.PurchasePromptLite)
local ProductPurchaseSurface = PurchasePromptLite.Enums.ProductPurchaseSurface
local getTTIEventName = PurchasePromptLite.getTTIEventName
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local getPurchaseSurface = require(PurchasePrompt.Utils.getPurchaseSurface)
local getProductTypeFromRequestType = require(PurchasePrompt.Utils.getProductTypeFromRequestType)

return function(a1)
    -- Line: 15
    -- upvalues: getPurchaseSurface (val), ProductPurchaseSurface (val), getTTIEventName (val)
    -- upvalues: TimeToInteractiveTracker (val), getProductTypeFromRequestType (val)
    local v1 = a1:getState()

    if (getPurchaseSurface(v1.purchaseAnalyticsMetadata)) ~= ProductPurchaseSurface.InExperience then
        return
    end

    local v2 = getTTIEventName(ProductPurchaseSurface.InExperience)
    TimeToInteractiveTracker.trackStart(v2)

    TimeToInteractiveTracker.updateMetadata(
        v2,
        {
            category = "unified_purchase_modal",
            page = ProductPurchaseSurface.InExperience,
            subcategory = getProductTypeFromRequestType(v1.promptRequest.requestType),
        }
    )
end