-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Flags.FFlagSkipPaymentSessionForPlainRobux
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local FFlagEnableInExperienceShop = (require(Parent.SharedFlags)).FFlagEnableInExperienceShop

return game:DefineFastFlag("SkipPaymentSessionForPlainRobux", false) and FFlagEnableInExperienceShop