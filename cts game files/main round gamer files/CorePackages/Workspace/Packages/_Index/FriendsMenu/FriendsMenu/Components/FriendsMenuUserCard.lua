-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Components.FriendsMenuUserCard
-- Decompile time: 5.00 ms

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Parent = FriendsMenu.Parent
local Context = FriendsMenu.Context
local getStandardSizeAvatarHeadShotRbxthumb = require(Parent.UserLib).Utils.getStandardSizeAvatarHeadShotRbxthumb
local FFlagFriendsMenuUseProfileFrameThumbnail = require(FriendsMenu.Flags.FFlagFriendsMenuUseProfileFrameThumbnail)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Interactable = UIBlox.Core.Control.Interactable
local useStyle = UIBlox.Core.Style.useStyle

require(FriendsMenu.friendsMenuModalType)

local Constants = require(FriendsMenu.Constants)
local SelectedUsersContext = require(Context.SelectedUsersContext)
local u51 = UDim.new(1, 0)

return (React.forwardRef(function(a1, a2)
    -- Line: 26
    -- upvalues: React (val), SelectedUsersContext (val), useStyle (val), getStandardSizeAvatarHeadShotRbxthumb (val)
    -- upvalues: FFlagFriendsMenuUseProfileFrameThumbnail (val), Interactable (val), Constants (val), u51 (val)
    -- upvalues: ImageSetLabel (val), Images (val), normalizeFontFace (val)
    local u5 = React.useContext(SelectedUsersContext)
    local v1 = useStyle()
    local Theme = v1.Theme
    local Font = v1.Font
    local v2 = getStandardSizeAvatarHeadShotRbxthumb(a1.userId, FFlagFriendsMenuUseProfileFrameThumbnail)
    local useCallback = React.useCallback
    local v3 = {a1.userId, u5.removeFriend, a1.onRemoved}
    local v4 = useCallback(
        function() -- Line: 36; upvalues: a1 (val), u5 (val)
            if a1.onRemoved then
                a1.onRemoved()
            end

            u5.removeFriend(a1.userId, a1.displayName)
        end,
        v3
    )
    local createElement = React.createElement
    local v5 = {
        Size = UDim2.new(0, Constants.FRIEND_MENU_CARD_SIZE, 0, Constants.FRIEND_MENU_CARD_SIZE),
        BackgroundTransparency = 1,
        LayoutOrder = a1.layoutOrder,
    }
    local Activated = React.Event.Activated
    v5[Activated] = if not a1.unremovable then v4 else nil
    v5.ref = a2

    return createElement(
        Interactable,
        v5,
        {
            AvatarContainer = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.fromScale(0.5, 0),
                    Size = UDim2.fromOffset(60, 60),
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = u51}
                    ),
                    Avatar = React.createElement(
                        ImageSetLabel,
                        {
                            ZIndex = 1,
                            Size = UDim2.fromOffset(60, 60),
                            BackgroundColor3 = Theme.UIDefault.Color,
                            Image = v2,
                        },
                        {
                            UICorner = React.createElement(
                                "UICorner",
                                {CornerRadius = u51}
                            ),
                        }
                    ),
                    CloseButton = if not a1.unremovable then
                        React.createElement(
                            ImageSetLabel,
                            {
                                ZIndex = 2,
                                AnchorPoint = Vector2.new(1, 0),
                                Position = UDim2.fromScale(1, 0),
                                Size = UDim2.fromOffset(16, 16),
                                BackgroundTransparency = Theme.SystemPrimaryDefault.Transparency,
                                BackgroundColor3 = Theme.SystemPrimaryDefault.Color,
                                Image = Images["icons/navigation/close_small"],
                                ImageColor3 = Theme.SystemPrimaryContent.Color,
                            },
                            {
                                UICorner = React.createElement(
                                    "UICorner",
                                    {CornerRadius = u51}
                                ),
                            }
                        )
                    else
                        nil,
                }
            ),
            DisplayName = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 1),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Position = UDim2.fromScale(0.5, 1),
                    Size = UDim2.fromOffset(Constants.FRIEND_MENU_CARD_SIZE, 0),
                    FontFace = normalizeFontFace(v1.Tokens.Typography.CaptionSmall.Font),
                    Text = a1.displayName,
                    TextColor3 = Theme.TextDefault.Color,
                    TextSize = Font.BaseSize * Font.Footer.RelativeSize,
                    TextTransparency = Theme.TextDefault.Transparency,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
        }
    )
end))