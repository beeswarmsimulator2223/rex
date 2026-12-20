-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.PurchaseFlow.BuyRobux.BuyRobuxFlowState
-- Decompile time: 1.05 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local addRawValueMethodToEnum = require(Parent.Utility.addRawValueMethodToEnum)
local v1 = {
    None = "None",
    Loading = "Loading",
    BuyRobux = "BuyRobux",
    PurchaseWarning = "PurchaseWarning",
    RobuxPurchasePending = "RobuxPurchasePending",
    RobuxGrantPending = "RobuxGrantPending",
    Error = "Error",
    Succeed = "Succeed",
    PurchaseVPC = "PurchaseVPC",
}
local v2 = require(Parent_2.enumerate)(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2