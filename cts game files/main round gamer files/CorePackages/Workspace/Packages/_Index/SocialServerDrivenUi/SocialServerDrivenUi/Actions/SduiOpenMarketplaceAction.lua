-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.SduiOpenMarketplaceAction
-- Decompile time: 0.63 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
require(Parent.SduiCoreSystem)

local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen

return function(a1, a2, a3, a4) -- Line: 12; upvalues: AvatarScreen (val); types: a4: userdata?
    a3.dependencies.getNavigation().navigate(AvatarScreen.Catalog)
end