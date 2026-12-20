-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.ContextualInformation.ContextualPlayedTogether
-- Decompile time: 1.49 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local PlayerContext = (require(Parent.UIBlox)).App.Indicator.PlayerContext

return function(a1)
    -- Line: 16
    -- upvalues: useLocalization (val), TextKeys (val), React (val), PlayerContext (val)
    -- types: a1: table
    local experienceName = a1.experienceName
    return React.createElement(
        PlayerContext,
        {
            text = (useLocalization({
                playedTogetherText = if experienceName == "" then
                    TextKeys.PlayedTogether
                else
                    {
                        TextKeys.PlayedTogetherInGameDescription,
                        experience_name = experienceName,
                    },
            })).playedTogetherText,
        }
    )
end