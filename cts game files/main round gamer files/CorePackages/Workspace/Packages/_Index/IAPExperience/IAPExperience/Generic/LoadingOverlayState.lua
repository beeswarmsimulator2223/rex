-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.LoadingOverlayState
-- Decompile time: 0.47 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local addRawValueMethodToEnum = require(Parent.Utility.addRawValueMethodToEnum)
local v1 = {
    None = "None",
    Loading = "Loading",
    PurchasingItem = "PurchasingItem",
    PurchasingRobux = "PurchasingRobux",
    WaitingForPurchase = "WaitingForPurchase",
    WaitingForRobux = "WaitingForRobux",
}
local v2 = require(Parent_2.enumerate)(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2