-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Actions.SetCartPricingResponse
-- Decompile time: 0.73 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
require(Parent.IAPExperience)

return require(script.Parent.makeActionCreator)(script.Name, "response")