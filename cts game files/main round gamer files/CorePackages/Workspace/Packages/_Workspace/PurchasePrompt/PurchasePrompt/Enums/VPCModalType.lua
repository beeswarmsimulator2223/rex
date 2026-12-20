-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Enums.VPCModalType
-- Decompile time: 0.60 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local enumerate = (require(Parent.PurchasePromptDeps)).enumerate
local addRawValueMethodToEnum = require(PurchasePrompt.Utils.addRawValueMethodToEnum)
local v1 = {None = "None", EnablePurchase = "EnablePurchase"}
local v2 = enumerate(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2