-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Components.FriendsListMsg
-- Decompile time: 1.75 ms

local Parent = script:FindFirstAncestor("FriendsMenu").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local LocalizationHelper = (require(Parent.NotificationsCommon)).LocalizationHelper
local useStyle = UIBlox.Core.Style.useStyle
local getLocalizedStrings = LocalizationHelper.getLocalizedStrings

return function(a1)
    -- Line: 18
    -- upvalues: useStyle (val), getLocalizedStrings (val), React (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useStyle()
    local Theme = v1.Theme
    local Font = v1.Font
    local v2 = Font.BaseSize * Font.Body.RelativeSize

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            Name = a1.msgType,
        },
        {
            subtitle = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    Text = (getLocalizedStrings({
                        errorFriendsList = "Feature.SettingsHub.Label.FriendsListLoadErrorMessage",
                        noResultFriendsList = "Feature.SettingsHub.Label.InviteSearchNoResults",
                    }))[a1.msgType],
                    TextColor3 = Theme.TextDefault.Color,
                    TextTransparency = Theme.TextDefault.Transparency,
                    TextSize = v2,
                    FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
                    Size = UDim2.new(1, 0, 0, v2),
                    Position = UDim2.new(0, 0, 0.4, 0),
                    TextYAlignment = Enum.TextYAlignment.Top,
                }
            ),
        }
    )
end