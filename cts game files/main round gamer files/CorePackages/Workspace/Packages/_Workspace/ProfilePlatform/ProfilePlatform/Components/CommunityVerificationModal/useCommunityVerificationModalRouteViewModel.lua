-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CommunityVerificationModal.useCommunityVerificationModalRouteViewModel
-- Decompile time: 2.46 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useNavigationProps = require(Parent.RobloxAppNavigation).useNavigationProps
local getProfilePlatform = require(ProfilePlatform.Networking.getProfilePlatform)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local getAvailableCommunityComponents = require(ProfilePlatform.Hooks.getAvailableCommunityComponents)

require(script.Parent.CommunityVerificationModal)

return function()
    -- Line: 16
    -- upvalues: useDispatch (val), useProfileWrapperContext (val), useNavigationProps (val), React (val)
    -- upvalues: getProfilePlatform (val), getAvailableCommunityComponents (val)
    local u1 = useDispatch()
    local v1 = useProfileWrapperContext()
    local profileType = v1.profileType
    local profileId = v1.profileId
    local v2 = {u1, profileType, profileId}

    return {
        disabledReason = (useNavigationProps(function(a1, a2) -- Line: 22
            return {disabledReason = a2.disabledReason}
        end)).disabledReason,
        onClose = React.useCallback(
            function()
                -- Line: 28
                -- upvalues: u1 (val), getProfilePlatform (upval), profileType (val), profileId (val)
                -- upvalues: getAvailableCommunityComponents (upval)
                u1(
                    getProfilePlatform.API({
                        includeComponentOrdering = true,
                        profileType = profileType,
                        profileId = profileId,
                        components = getAvailableCommunityComponents(),
                    })
                )
            end,
            v2
        ),
    }
end