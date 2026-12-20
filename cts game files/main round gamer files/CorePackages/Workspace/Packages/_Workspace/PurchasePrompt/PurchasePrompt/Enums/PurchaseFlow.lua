-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Enums.PurchaseFlow
-- Decompile time: 1.30 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local enumerate = (require(Parent.PurchasePromptDeps)).enumerate
local addRawValueMethodToEnum = require(PurchasePrompt.Utils.addRawValueMethodToEnum)
local v1 = {
    None = "None",
    Product = "Product",
    RobuxUpsell = "RobuxUpsell",
    RobuxUpsellV2 = "RobuxUpsellV2",
    LargeRobuxUpsell = "LargeRobuxUpsell",
}
local v2 = enumerate(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2