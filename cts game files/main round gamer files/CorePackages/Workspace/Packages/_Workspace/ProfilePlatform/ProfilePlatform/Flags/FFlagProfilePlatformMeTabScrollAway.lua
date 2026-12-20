-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Flags.FFlagProfilePlatformMeTabScrollAway
-- Decompile time: 2.88 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local FFlagEnableBottomNavOnMarketplace = (require(Parent.SharedFlags)).FFlagEnableBottomNavOnMarketplace
local FFlagAXEnableProfileTab = (require(Parent.SharedFlags)).FFlagAXEnableProfileTab
local FFlagAppIaScopedScrollAway = (require(Parent.SharedFlags)).FFlagAppIaScopedScrollAway

return FFlagAXEnableProfileTab
    and FFlagAppIaScopedScrollAway
        and FFlagEnableBottomNavOnMarketplace and game:DefineFastFlag("ProfilePlatformMeTabScrollAway", false)