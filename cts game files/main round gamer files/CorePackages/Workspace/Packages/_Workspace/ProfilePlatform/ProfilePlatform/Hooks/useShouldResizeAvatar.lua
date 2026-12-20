-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useShouldResizeAvatar
-- Decompile time: 1.39 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local FFlagProfilePlatformMeTabMobileProfileHero = require(Parent.SharedFlags).FFlagProfilePlatformMeTabMobileProfileHero
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagProfilePlatformEnableAvatarBackground = require(Parent.SharedFlags).FFlagProfilePlatformEnableAvatarBackground
local u35 = game:DefineFastFlag("ProfilePlatformMeTabHeroDecoupleAvatarBackground", false)

return function()
    -- Line: 16
    -- upvalues: FFlagProfilePlatformMeTabMobileProfileHero (val), FFlagAXEnableProfileTab (val), u35 (val)
    -- upvalues: FFlagProfilePlatformEnableAvatarBackground (val), useProfileWrapperContext (val)
    -- upvalues: useProfileFormFactor (val), Enums (val)
    if not FFlagProfilePlatformMeTabMobileProfileHero or not FFlagAXEnableProfileTab then
        return false
    end

    if not u35 and not FFlagProfilePlatformEnableAvatarBackground then
        return false
    end

    local v1 = useProfileWrapperContext()
    local v2 = useProfileFormFactor().formFactor == Enums.ProfileFormFactor.Wide
    local v3 = false

    if v1.forceFullView == true then
        v3 = not v2
    end

    return v3
end