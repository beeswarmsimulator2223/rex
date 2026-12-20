-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Components.EmptyFriendsList
-- Decompile time: 2.79 ms

local Parent = script:FindFirstAncestor("FriendsMenu").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local LocalizationHelper = (require(Parent.NotificationsCommon)).LocalizationHelper
local useStyle = UIBlox.Core.Style.useStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local getLocalizedStrings = LocalizationHelper.getLocalizedStrings
local u31 = Images["icons/menu/friends_large"]

return function()
    -- Line: 20
    -- upvalues: useStyle (val), getLocalizedStrings (val), React (val), ImageSetLabel (val), u31 (val)
    -- upvalues: normalizeFontFace (val)
    local v1 = useStyle()
    local Theme = v1.Theme
    local Font = v1.Font
    local v2 = getLocalizedStrings({noFriendsText = "Feature.SettingsHub.Label.NoFriendsPageMessage"})
    local v3 = Font.BaseSize * Font.Body.RelativeSize

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Name = "EmptyFriendsList",
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, -20),
        },
        {
            listLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 12),
                }
            ),
            friendsIcon = React.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Image = u31,
                    Size = UDim2.new(0, 48, 0, 48),
                }
            ),
            subtitle = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    LayoutOrder = 2,
                    Text = v2.noFriendsText,
                    TextColor3 = Theme.TextDefault.Color,
                    TextTransparency = Theme.TextDefault.Transparency,
                    TextSize = v3,
                    FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
                    Size = UDim2.new(1, 0, 0, v3),
                    TextYAlignment = Enum.TextYAlignment.Top,
                }
            ),
        }
    )
end