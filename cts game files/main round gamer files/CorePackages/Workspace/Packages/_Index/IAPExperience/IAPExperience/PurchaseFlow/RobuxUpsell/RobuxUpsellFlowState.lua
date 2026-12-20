-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.PurchaseFlow.RobuxUpsell.RobuxUpsellFlowState
-- Decompile time: 1.35 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local addRawValueMethodToEnum = require(Parent.Utility.addRawValueMethodToEnum)
local v1 = {
    None = "None",
    Loading = "Loading",
    PurchaseModal = "PurchaseModal",
    GenericPurchaseModal = "GenericPurchaseModal",
    LargeRobuxPurchaseModal = "LargeRobuxPurchaseModal",
    PurchaseWarning = "PurchaseWarning",
    TwoStepRequired = "TwoStepRequired",
    RobuxPurchasePending = "RobuxPurchasePending",
    RobuxGrantPending = "RobuxGrantPending",
    ItemPurchasePending = "ItemPurchasePending",
    Success = "Success",
    LeaveRobloxWarning = "LeaveRobloxWarning",
    Error = "Error",
    PurchaseVPCModal = "PurchaseVPCModal",
}
local v2 = require(Parent_2.enumerate)(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2