-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.UserProfileHeader.UserProfileSettingsToggle
-- Decompile time: 6.19 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Toggle = Foundation.Toggle
local ToggleSize = Foundation.Enums.ToggleSize
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local HorizontalPageMargin = UIBlox.App.Container.HorizontalPageMargin
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local UserProfileSettingsNetworking = require(ProfilePlatform.Networking.UserProfileSettingsNetworking)
local refreshProfilePlatformUserProfileHeader = require(ProfilePlatform.Networking.refreshProfilePlatformUserProfileHeader)

return function(a1)
    -- Line: 27
    -- upvalues: useProfileWrapperContext (val), useStyle (val), useDispatch (val), React (val)
    -- upvalues: UserProfileSettingsNetworking (val), refreshProfilePlatformUserProfileHeader (val)
    -- upvalues: HorizontalPageMargin (val), StyledTextLabel (val), Toggle (val), ToggleSize (val)
    -- types: a1: table
    local u2 = useProfileWrapperContext()
    local v1 = useStyle()
    local u6 = useDispatch()

    return React.createElement(
        HorizontalPageMargin,
        {backgroundTransparency = 1, size = a1.size, layoutOrder = a1.layoutOrder},
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 8),
                }
            ),
            Label = React.createElement(
                StyledTextLabel,
                {
                    text = "In-experience name:",
                    fontStyle = v1.Font.CaptionHeader,
                    colorStyle = v1.Theme.TextEmphasis,
                    automaticSize = Enum.AutomaticSize.XY,
                }
            ),
            Toggle = React.createElement(
                Toggle,
                {
                    label = "",
                    size = ToggleSize.Medium,
                    isChecked = a1.isInExperienceNameEnabled,
                    onActivated = React.useCallback(function(a1)
                        -- Line: 32
                        -- upvalues: u6 (val), UserProfileSettingsNetworking (upval)
                        -- upvalues: refreshProfilePlatformUserProfileHeader (upval), u2 (val)
                        -- types: a1: boolean
                        (u6(
                            (UserProfileSettingsNetworking.SetUserProfileSettings.API({isInExperienceNameEnabled = a1}))
                        )):andThen(function(a1)
                            -- Line: 35
                            -- upvalues: u6 (upval), refreshProfilePlatformUserProfileHeader (upval), u2 (upval)
                            if a1.responseBody.successfullyUpdated then
                                u6(refreshProfilePlatformUserProfileHeader(u2.profileId))
                            end
                        end)
                    end),
                }
            ),
        }
    )
end