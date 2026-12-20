-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.QRCodeFriendRequestNotification.QRCodeFriendRequestNotification
-- Decompile time: 6.97 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local TextKeys = require(ProfileQRCode.Common.TextKeys)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local useLocalUserInfo = require(ProfileQRCode.Utils.useLocalUserInfo)
local useAnalytics = require(ProfileQRCode.Analytics.useAnalytics)
local EventNames = require(ProfileQRCode.Analytics.EventNames)
local u63 = Images["icons/menu/scanqr"]
local u64 = Images["icons/navigation/close"]

return function(a1)
    -- Line: 44
    -- upvalues: useLocalization (val), TextKeys (val), useStyle (val), useLocalUserInfo (val), useAnalytics (val)
    -- upvalues: React (val), EventNames (val), ImageSetLabel (val), u63 (val), StyledTextLabel (val), IconButton (val)
    -- upvalues: u64 (val), IconSize (val), Button (val), ButtonType (val), StandardButtonSize (val)
    -- types: a1: table
    local v1 = useLocalization({
        notificationRequest = TextKeys.NotificationRequestText,
        acceptFriend = TextKeys.AcceptFriend,
    })
    local v2 = useStyle()
    local v3 = useLocalUserInfo(a1.userId)
    local u14 = useAnalytics()
    local v4, u19 = React.useState(false)
    local useEffect = React.useEffect
    local v5 = {a1.userId}

    useEffect(
        function() -- Line: 55; upvalues: u14 (val), EventNames (upval), a1 (val)
            u14.fireEvent(
                EventNames.QRPageFriendRequestBannerShown,
                {qrCodeBannerQueueSize = a1.notificationQueueSize}
            )
        end,
        v5
    )

    return React.createElement(
        "Frame",
        {
            ZIndex = 2,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(1, 0),
            BackgroundColor3 = v2.Theme.BackgroundUIDefault.Color,
            BackgroundTransparency = v2.Theme.BackgroundUIDefault.Transparency,
        },
        {
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingBottom = UDim.new(0, 12),
                    PaddingLeft = UDim.new(0, 12),
                    PaddingRight = UDim.new(0, 12),
                    PaddingTop = UDim.new(0, 12),
                }
            ),
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 8)}
            ),
            UIStroke = React.createElement(
                "UIStroke",
                {
                    Thickness = 1,
                    Color = v2.Theme.Divider.Color,
                    Transparency = v2.Theme.Divider.Transparency,
                }
            ),
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
            UISizeConstraint = React.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(640, (1 / 0))}
            ),
            UpperFrame = React.createElement(
                "Frame",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.fromScale(1, 0),
                },
                {
                    UIPadding = React.createElement(
                        "UIPadding",
                        {PaddingBottom = UDim.new(0, 12)}
                    ),
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    QRCodeImageFrame = React.createElement(
                        "Frame",
                        {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, 40, 0, 40),
                        },
                        {
                            QRImage = React.createElement(
                                ImageSetLabel,
                                {
                                    BackgroundTransparency = 1,
                                    ImageTransparency = 0,
                                    Image = u63,
                                    ImageColor3 = v2.Theme.TextEmphasis.Color,
                                    Size = UDim2.new(0, 40, 0, 40),
                                }
                            ),
                        }
                    ),
                    TextFrame = React.createElement(
                        "Frame",
                        {
                            LayoutOrder = 2,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, -72, 0, 0),
                        },
                        {
                            UIPadding = React.createElement(
                                "UIPadding",
                                {
                                    PaddingLeft = UDim.new(0, 16),
                                    PaddingRight = UDim.new(0, 16),
                                }
                            ),
                            Layout = React.createElement(
                                "UIListLayout",
                                {SortOrder = Enum.SortOrder.LayoutOrder}
                            ),
                            Username = React.createElement(
                                StyledTextLabel,
                                {
                                    layoutOrder = 1,
                                    textWrapped = true,
                                    text = v3.displayName,
                                    fontStyle = v2.Font.Header2,
                                    colorStyle = v2.Theme.TextDefault,
                                    size = UDim2.new(1, 0, 0, 20),
                                    automaticSize = Enum.AutomaticSize.Y,
                                    textXAlignment = Enum.TextXAlignment.Left,
                                    textYAlignment = Enum.TextYAlignment.Center,
                                }
                            ),
                            Spacer1 = React.createElement(
                                "Frame",
                                {
                                    BorderSizePixel = 0,
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 2,
                                    Size = UDim2.new(1, 0, 0, 5),
                                }
                            ),
                            Description = React.createElement(
                                StyledTextLabel,
                                {
                                    layoutOrder = 3,
                                    textWrapped = true,
                                    lineHeight = 1,
                                    text = v1.notificationRequest,
                                    fontStyle = v2.Font.Body,
                                    colorStyle = v2.Theme.TextDefault,
                                    size = UDim2.new(1, 0, 0, 28),
                                    automaticSize = Enum.AutomaticSize.Y,
                                    textXAlignment = Enum.TextXAlignment.Left,
                                    textYAlignment = Enum.TextYAlignment.Center,
                                }
                            ),
                        }
                    ),
                    CloseButtonFrame = React.createElement(
                        "Frame",
                        {
                            LayoutOrder = 3,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, 32, 0, 32),
                        },
                        {
                            CloseButton = React.createElement(
                                IconButton,
                                {
                                    icon = u64,
                                    iconSize = IconSize.Medium,
                                    onActivated = a1.onClose,
                                    anchorPoint = Vector2.new(0.13, 0.13),
                                }
                            ),
                        }
                    ),
                }
            ),
            AcceptButton = React.createElement(
                Button,
                {
                    layoutOrder = 2,
                    buttonType = ButtonType.PrimarySystem,
                    standardSize = StandardButtonSize.Small,
                    text = v1.acceptFriend,
                    fontStyle = v2.Font.CaptionBody,
                    isDisabled = v4,
                    onActivated = function() -- Line: 182; upvalues: u19 (val), a1 (val)
                        u19(true)
                        a1.onAccept(a1.userId)
                    end,
                }
            ),
        }
    )
end