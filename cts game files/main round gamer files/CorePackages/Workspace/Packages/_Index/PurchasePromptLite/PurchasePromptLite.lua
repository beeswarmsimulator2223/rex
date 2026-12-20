-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PurchasePromptLite.PurchasePromptLite
-- Decompile time: 0.64 ms

local ProductPurchaseSurface = require(script.Enums.ProductPurchaseSurface)
return {
    Enums = {
        ProductKind = require(script.Enums.ProductKind),
        ProductPurchaseSurface = ProductPurchaseSurface,
        PurchaseLookItemStatusEnum = require(script.Enums.PurchaseLookItemStatusEnum),
        PurchaseLookStatusEnum = require(script.Enums.PurchaseLookStatusEnum),
    },
    Events = require(script.Events.PurchaseEvents),
    Thunks = {
        OpenCentralOverlayForUnifiedPurchasePrompt = require(script.State.Thunks.OpenCentralOverlayForUnifiedPurchasePrompt),
    },
    getIsUserEligibleForUnifiedPurchaseFlow = require(script.Utils.getIsUserEligibleForUnifiedPurchaseFlow),
    getTTIEventName = require(script.Utils.getTTIEventName),
    ["jest.config"] = script["jest.config"],
}