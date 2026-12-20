-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Actions.RequestBundlePurchase
-- Decompile time: 0.63 ms

local Parent = script.Parent.Parent
return require(script.Parent.makeActionCreator)(script.Name, "id", "idempotencyKey", "purchaseAuthToken", "collectibleItemId", "collectibleItemInstanceId", "collectibleProductId", "expectedPrice")