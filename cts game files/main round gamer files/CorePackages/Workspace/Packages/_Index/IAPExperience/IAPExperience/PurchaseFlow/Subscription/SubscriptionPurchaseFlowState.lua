-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.PurchaseFlow.Subscription.SubscriptionPurchaseFlowState
-- Decompile time: 0.58 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local addRawValueMethodToEnum = require(Parent.Utility.addRawValueMethodToEnum)
local v1 = {None = "None", PurchaseModal = "PurchaseModal", Error = "Error", PurchaseVPCModal = "PurchaseVPCModal"}
local v2 = require(Parent_2.enumerate)(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2