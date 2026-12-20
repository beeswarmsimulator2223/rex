-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.getAvailableCommunityComponents
-- Decompile time: 4.14 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent

require(ProfilePlatform.Types.Component)

local Enums = require(ProfilePlatform.Common.Enums)
local getSupportedActionsForProfileType = require(ProfilePlatform.Hooks.getSupportedActionsForProfileType)
local FFlagAddCommunityLockedToCommunityProfile = require(Parent.SharedFlags).FFlagAddCommunityLockedToCommunityProfile
local FFlagAddEventsToCommunityProfile = require(ProfilePlatform.Flags.FFlagAddEventsToCommunityProfile)
local FFlagHideLeaveFromOpenCommunityOwner = require(ProfilePlatform.Flags.FFlagHideLeaveFromOpenCommunityOwner)
local FFlagGroupAnnouncementsSdui = require(Parent.SharedFlags).FFlagGroupAnnouncementsSdui
local FFlagGroupForumsDiscoverySdui = (require(Parent.SharedFlags)).FFlagGroupForumsDiscoverySdui

return function()
    -- Line: 14
    -- upvalues: Enums (val), getSupportedActionsForProfileType (val), FFlagAddCommunityLockedToCommunityProfile (val)
    -- upvalues: FFlagHideLeaveFromOpenCommunityOwner (val), FFlagAddEventsToCommunityProfile (val)
    -- upvalues: FFlagGroupAnnouncementsSdui (val), FFlagGroupForumsDiscoverySdui (val)
    local v1 = {
        {component = Enums.Components.CommunityProfileHeader},
        {component = Enums.Components.About},
        {
            isActionsV2Supported = true,
            component = Enums.Components.Actions,
            supportedActions = getSupportedActionsForProfileType(Enums.ProfileTypes.Community),
        },
        {component = Enums.Components.Experiences},
        {component = Enums.Components.Store},
        {component = Enums.Components.ViewFullProfile},
        {component = Enums.Components.CoverPhoto},
    }
    table.insert(
        v1,
        {component = Enums.Components.SocialLinks}
    )

    if FFlagAddCommunityLockedToCommunityProfile then
        table.insert(
            v1,
            {component = Enums.Components.CommunityLocked}
        )
    end

    if FFlagHideLeaveFromOpenCommunityOwner then
        table.insert(
            v1,
            {component = Enums.Components.CommunityDeactivated}
        )
    end

    if FFlagAddEventsToCommunityProfile then
        table.insert(
            v1,
            {component = Enums.Components.Events}
        )
    end

    if FFlagGroupAnnouncementsSdui then
        table.insert(
            v1,
            {component = Enums.Components.Announcements}
        )
    end

    if FFlagGroupForumsDiscoverySdui then
        table.insert(
            v1,
            {component = Enums.Components.GroupForumsDiscovery}
        )
    end

    return v1
end