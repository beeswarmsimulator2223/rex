-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Flags.FFlagSkipBuyDelayForExperienceShop
-- Decompile time: 2.29 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local SharedFlags = require(Parent.SharedFlags)
local FFlagPromptPurchaseClearStateOnCompletion_2 = require(script.Parent.FFlagPromptPurchaseClearStateOnCompletion)

return SharedFlags.FFlagSkipBuyDelayForExperienceShop and FFlagPromptPurchaseClearStateOnCompletion_2