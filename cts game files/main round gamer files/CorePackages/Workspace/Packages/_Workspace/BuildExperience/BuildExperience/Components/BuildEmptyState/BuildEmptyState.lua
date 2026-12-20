-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildEmptyState.BuildEmptyState
-- Decompile time: 4.00 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Players = game:GetService("Players")
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceCompactEmptyState = require(BuildExperience.Flags.FFlagBuildExperienceCompactEmptyState)
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 33
    -- upvalues: Players (val), useLocalization (val), LocalizationStrings (val), useTokens (val)
    -- upvalues: FFlagBuildExperienceCompactEmptyState (val), React (val), View (val), Icon (val), IconName (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local newUserSubline, v1
    local LocalPlayer = Players.LocalPlayer
    local DisplayName = if not LocalPlayer then "" else LocalPlayer.DisplayName
    local v2 = useLocalization({
        newUserSubline = LocalizationStrings.BUILD_NEW_USER_SUBLINE,
        newUserTitle = LocalizationStrings.BUILD_NEW_USER_TITLE,
        subline = LocalizationStrings.BUILD_SUBLINE,
        title = if DisplayName == "" then
            LocalizationStrings.BUILD_GREETING
        else
            {LocalizationStrings.BUILD_GREETING_WITH_NAME, DISPLAY_NAME = DisplayName},
    })
    local v3 = useTokens()
    local Size_1200 = if not FFlagBuildExperienceCompactEmptyState then
        v3.Size.Size_1400
    else
        if a1.isCompact ~= true then v3.Size.Size_1400 else v3.Size.Size_1200

    if a1.isNewBuildUser ~= true then
        newUserSubline = v2.subline
        v1 = a1.message or v2.title
    else
        newUserSubline = v2.newUserSubline
        v1 = a1.message or v2.newUserTitle
    end

    return React.createElement(
        View,
        {
            tag = "col align-x-center gap-small auto-xy",
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId or "BuildEmptyState",
        },
        {
            Nebula = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    name = IconName.Nebula,
                    size = Size_1200,
                    style = v3.Color.Content.Emphasis,
                    testId = if not FFlagBuildExperienceCompactEmptyState then nil else "BuildEmptyState.Icon",
                }
            ),
            Headings = React.createElement(
                View,
                {LayoutOrder = 2, tag = "col align-x-center gap-xxsmall auto-xy"},
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-heading-small content-emphasis",
                            Text = v1,
                        }
                    ),
                    Subline = if a1.message ~= nil then
                        nil
                    else
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                tag = "auto-xy text-body-medium content-default",
                                Text = newUserSubline,
                            }
                        ),
                }
            ),
        }
    )
end