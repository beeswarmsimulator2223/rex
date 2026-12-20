-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useShouldShowContextualInformation
-- Decompile time: 1.84 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local FFlagProfilePlatformAddCurrentlyPlaying = require(ProfilePlatform.Flags.FFlagProfilePlatformAddCurrentlyPlaying)
local FFlagRemoveMutualFriendsContextualInfo = require(ProfilePlatform.Flags.FFlagRemoveMutualFriendsContextualInfo)

return function(a1)
    -- Line: 9
    -- upvalues: useProfileJsonComponent (val), Enums (val), FFlagProfilePlatformAddCurrentlyPlaying (val)
    -- upvalues: FFlagRemoveMutualFriendsContextualInfo (val)
    -- types: a1: string?
    local v1 = useProfileJsonComponent(Enums.Components.UserProfileHeader) or {}
    local contextualInformation = v1.contextualInformation
    local context = contextualInformation and contextualInformation.context

    if context and context ~= "None" then
        if context ~= Enums.ContextualTypes.Presence then
            if FFlagProfilePlatformAddCurrentlyPlaying
                and a1 == Enums.PresenceTypes.InGame
                and context == Enums.ContextualTypes.Presence then
                return false
            end

            if FFlagRemoveMutualFriendsContextualInfo
                and context == Enums.ContextualTypes.MutualFriends then
                return false
            end

            return true
        end

        if a1 ~= Enums.PresenceTypes.Online and a1 ~= Enums.PresenceTypes.Offline then
            if FFlagProfilePlatformAddCurrentlyPlaying
                and a1 == Enums.PresenceTypes.InGame
                and context == Enums.ContextualTypes.Presence then
                return false
            end

            if FFlagRemoveMutualFriendsContextualInfo
                and context == Enums.ContextualTypes.MutualFriends then
                return false
            end

            return true
        end

        return false
    end

    return false
end