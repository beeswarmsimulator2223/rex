-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Enums.Counter
-- Decompile time: 1.01 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local enumerate = (require(Parent.PurchasePromptDeps)).enumerate
local addRawValueMethodToEnum = require(PurchasePrompt.Utils.addRawValueMethodToEnum)
local v1 = {
    UpsellModalShown = "UpsellModalShown",
    UpsellModalShownAgain = "UpsellModalShownAgain",
    UpsellGenericModalShown = "UpsellGenericModalShown",
    UpsellGenericModalShownAgain = "UpsellGenericModalShownAgain",
    Cancelled = "Cancelled",
    UpsellFailedNotEnoughRobux = "UpsellFailedNotEnoughRobux",
    UpsellFailedNativePurchase = "UpsellFailedNativePurchase",
    Failed = "Failed",
    Success = "Success",
}
local v2 = enumerate(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2