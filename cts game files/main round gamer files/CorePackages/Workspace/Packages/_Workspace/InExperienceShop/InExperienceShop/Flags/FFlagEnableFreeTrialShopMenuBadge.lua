-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Flags.FFlagEnableFreeTrialShopMenuBadge
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
return game:DefineFastFlag("EnableFreeTrialShopMenuBadge", false)
    and require(script.Parent.FFlagLuaAppEnableGamePassFreeTrials)
        and require(Parent.SharedFlags).FFlagEnableCustomTextInMenuTrailingBadge