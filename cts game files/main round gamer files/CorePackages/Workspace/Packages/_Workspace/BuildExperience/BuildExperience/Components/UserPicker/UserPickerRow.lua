-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.UserPicker.UserPickerRow
-- Decompile time: 3.33 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useUserProfileInfo = require(script.Parent.useUserProfileInfo)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local Icon = Foundation.Icon
local List = Foundation.List
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local AccessoryType = Foundation.Enums.AccessoryType
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize

return function(a1)
    -- Line: 36
    -- upvalues: useUserProfileInfo (val), useLocalization (val), LocalizationStrings (val), useTokens (val)
    -- upvalues: React (val), Icon (val), IconName (val), IconSize (val), List (val), AccessoryType (val), View (val)
    -- types: a1: table
    local v1 = useUserProfileInfo(a1.userId)
    local v2 = useLocalization({
        unknownUser = LocalizationStrings.PRIVATE_INVITES_UNKNOWN_USER,
        username = {LocalizationStrings.USER_PICKER_USERNAME, USERNAME = v1.username},
    })
    local unknownUser = v2.unknownUser
    local username = v2.username
    local v3 = useTokens()

    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
            onActivated = a1.onToggle,
            stateLayer = {},
            isDisabled = a1.isDisabled,
            testId = a1.testId,
        },
        {
            Item = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    Item = React.createElement(
                        List.Item,
                        {
                            leading = {type = AccessoryType.Avatar, userId = a1.userId},
                            title = if v1.displayName == "" then unknownUser else v1.displayName,
                            description = username,
                            trailing = if not a1.isSelected then
                                nil
                            else
                                React.createElement(
                                    Icon,
                                    {
                                        name = IconName.CheckLarge,
                                        size = IconSize.Medium,
                                        style = v3.Color.Content.Emphasis,
                                    }
                                ),
                        }
                    ),
                    Scrim = if not a1.isDisabled then
                        nil
                    else
                        React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 0.5,
                                BorderSizePixel = 0,
                                ZIndex = 2,
                                Size = UDim2.fromScale(1, 1),
                                BackgroundColor3 = v3.Color.Surface.Surface_100.Color3,
                            }
                        ),
                }
            ),
        }
    )
end