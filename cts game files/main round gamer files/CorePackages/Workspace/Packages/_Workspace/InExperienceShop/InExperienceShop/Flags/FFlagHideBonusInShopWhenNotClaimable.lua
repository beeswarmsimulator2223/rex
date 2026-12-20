-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Flags.FFlagHideBonusInShopWhenNotClaimable
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local FFlagEnableInExperienceShop = (require(Parent.SharedFlags)).FFlagEnableInExperienceShop

return game:DefineFastFlag("HideBonusInShopWhenNotClaimable", false) and FFlagEnableInExperienceShop