-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Actions.SetRobloxSubscriptionProducts
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
require(Parent.RobloxSubscriptionPurchaseApp)

return require(script.Parent.makeActionCreator)(script.Name, "robloxSubscriptionProducts")