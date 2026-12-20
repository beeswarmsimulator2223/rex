-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.types
-- Decompile time: 0.92 ms

local Parent = script:FindFirstAncestor("PurchasePrompt").Parent
require(Parent.IAPExperience)

local PurchasePromptLite = require(Parent.PurchasePromptLite)
require(Parent.LuauPolyfill)

return {ProductTypeEnum = PurchasePromptLite.Enums.ProductKind}