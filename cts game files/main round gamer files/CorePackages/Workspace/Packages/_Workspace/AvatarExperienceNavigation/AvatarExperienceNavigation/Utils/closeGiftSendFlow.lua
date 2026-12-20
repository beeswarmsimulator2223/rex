-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.Utils.closeGiftSendFlow
-- Decompile time: 0.55 ms

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local AvatarScreen = require(AvatarExperienceNavigation.Enums.AvatarScreen)
local ClearScreens = require(AvatarExperienceNavigation.NavigationActions.ClearScreens)

require(AvatarExperienceNavigation.Types.NavigationType)

return function(a1) -- Line: 8; upvalues: ClearScreens (val), AvatarScreen (val)
    a1.dispatch(
        ClearScreens({AvatarScreen.SendGiftRecipientPicker, AvatarScreen.SendGiftReview})
    )
end