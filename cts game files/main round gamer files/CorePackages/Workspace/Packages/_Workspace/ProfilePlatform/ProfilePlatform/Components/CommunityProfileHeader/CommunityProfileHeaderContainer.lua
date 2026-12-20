-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CommunityProfileHeader.CommunityProfileHeaderContainer
-- Decompile time: 4.49 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local UserLib = require(Parent.UserLib)
local Constants = UserLib.Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local VerifiedBadges = require(Parent.VerifiedBadges)
local Enums = require(ProfilePlatform.Common.Enums)
local getDeepValue = require(ProfilePlatform.Utils.getDeepValue)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local FFlagEnablePressingCommunityOwnerInPeekView = require(ProfilePlatform.Flags.FFlagEnablePressingCommunityOwnerInPeekView)
local CommunityProfileHeader = require(ProfilePlatform.Components.CommunityProfileHeader.CommunityProfileHeader)

return function(a1)
    -- Line: 36
    -- upvalues: useProfileWrapperContext (val), useProfileJsonComponent (val), Enums (val), VerifiedBadges (val)
    -- upvalues: getDeepValue (val), getRbxthumbWithTypeSizeAndOptions (val), Constants (val)
    -- upvalues: FFlagEnablePressingCommunityOwnerInPeekView (val), React (val), CommunityProfileHeader (val)
    -- types: a1: table
    local profileId = useProfileWrapperContext().profileId
    local v1 = useProfileJsonComponent(Enums.Components.CommunityProfileHeader)

    return React.createElement(
        CommunityProfileHeader,
        {
            layoutOrder = a1.layoutOrder,
            name = if not v1.isVerified then
                v1.name
            else
                ("%*%*"):format(v1.name, VerifiedBadges.emoji.verified),
            ownerName = if not v1.ownerIsVerified then
                v1.ownerName
            else
                ("%*%*"):format(v1.ownerName, VerifiedBadges.emoji.verified),
            membersCount = getDeepValue(v1, "counts.membersCount") or 0,
            hasSocialModules = v1.hasSocialModules,
            thumbnail = getRbxthumbWithTypeSizeAndOptions(profileId, Constants.RbxthumbTypes.GroupIcon, 150),
            ownerUserId = if not FFlagEnablePressingCommunityOwnerInPeekView then
                nil
            else
                if not FFlagEnablePressingCommunityOwnerInPeekView then nil else v1.ownerUserId,
        }
    )
end