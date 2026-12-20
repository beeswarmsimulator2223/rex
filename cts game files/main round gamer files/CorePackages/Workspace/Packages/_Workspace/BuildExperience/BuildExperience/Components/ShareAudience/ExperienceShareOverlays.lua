-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ShareAudience.ExperienceShareOverlays
-- Decompile time: 2.42 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FriendsOnlyShareDialog = require(BuildExperience.Components.ShareAudience.FriendsOnlyShareDialog)
local PlaytestersOnlyShareDialog = require(BuildExperience.Components.ShareAudience.PlaytestersOnlyShareDialog)

require(BuildExperience.utils.useExperienceShareFlow)

return function(a1)
    -- Line: 27
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), FriendsOnlyShareDialog (val)
    -- upvalues: PlaytestersOnlyShareDialog (val)
    -- types: a1: table
    local shareLinkError = useLocalization({shareLinkError = LocalizationStrings.PRIVATE_INVITES_SHARE_LINK_ERROR}).shareLinkError
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v1 = {
        FriendsOnlyShareDialog = if a1.activeDialog ~= "friends" then
            nil
        else
            React.createElement(
                FriendsOnlyShareDialog,
                {onCancel = a1.onCancel, onShare = a1.onConfirmFriends}
            ),
    }
    v1.PlaytestersOnlyShareDialog = if a1.activeDialog ~= "playtesters" then
        nil
    else
        React.createElement(
            PlaytestersOnlyShareDialog,
            {
                onCancel = a1.onCancel,
                onShare = a1.onConfirmPlaytesters,
                errorText = if not a1.hasShareError then nil else shareLinkError,
            }
        )

    return createElement(Fragment, nil, v1)
end