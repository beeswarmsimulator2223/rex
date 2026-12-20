-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.ContextualInformation.ContextualGeneric
-- Decompile time: 1.36 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local PlayerContext = UIBlox.App.Indicator.PlayerContext
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Enums = require(ProfilePlatform.Common.Enums)

return function(a1)
    -- Line: 21
    -- upvalues: useLocalization (val), Enums (val), TextKeys (val), Images (val), React (val), PlayerContext (val)
    -- types: a1: table
    local v1 = {}
    v1[Enums.ContextualTypes.AccountDeleted] = TextKeys.AccountDeleted
    v1[Enums.ContextualTypes.IsYourself] = TextKeys.ThisIsYou
    v1[Enums.ContextualTypes.PreviousUsername] = TextKeys.Previously
    v1[Enums.ContextualTypes.YouAreFollowing] = TextKeys.YouAreFollowing
    v1[Enums.ContextualTypes.FollowsYou] = TextKeys.FollowsYou
    v1[Enums.ContextualTypes.PlayedTogether] = TextKeys.PlayedTogether
    v1[Enums.ContextualTypes.OffNetworkFriendRequest] = TextKeys.FriendInvite
    v1[Enums.ContextualTypes.SentFromQrCode] = TextKeys.FromQRCode
    v1[Enums.ContextualTypes.SentFromExperience] = {TextKeys.SentFromWithContext, gameName = a1.experienceName}
    local v2 = useLocalization(v1)
    local contextualType = a1.contextualType
    local v3 = v2[contextualType]
    local v4 = nil

    if contextualType == Enums.ContextualTypes.YouAreFollowing
        or contextualType == Enums.ContextualTypes.FollowsYou then
        v4 = Images["icons/status/player/following"]
    end

    return React.createElement(
        PlayerContext,
        {text = a1.textOverride or v3, icon = a1.iconOverride or v4}
    )
end