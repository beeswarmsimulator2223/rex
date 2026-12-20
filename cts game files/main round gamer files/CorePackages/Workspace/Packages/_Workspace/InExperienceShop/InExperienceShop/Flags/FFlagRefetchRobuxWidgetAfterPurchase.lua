-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Flags.FFlagRefetchRobuxWidgetAfterPurchase
-- Decompile time: 0.49 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local FFlagEnableBonusJwtInShop = (require(Parent.SharedFlags)).FFlagEnableBonusJwtInShop

return game:DefineFastFlag("RefetchRobuxWidgetAfterPurchase", false) and FFlagEnableBonusJwtInShop