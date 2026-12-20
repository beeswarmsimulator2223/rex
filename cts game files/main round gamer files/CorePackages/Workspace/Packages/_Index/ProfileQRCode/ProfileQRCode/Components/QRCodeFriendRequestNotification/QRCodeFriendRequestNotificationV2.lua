-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.QRCodeFriendRequestNotification.QRCodeFriendRequestNotificationV2
-- Decompile time: 7.61 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local Button = Foundation.Button
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local TextKeys = require(ProfileQRCode.Common.TextKeys)
local useLocalization = Localization.Hooks.useLocalization
local useLocalUserInfo = require(ProfileQRCode.Utils.useLocalUserInfo)
local useCombinedUserName = require(ProfileQRCode.Utils.useCombinedUserName)
local useAnalytics = require(ProfileQRCode.Analytics.useAnalytics)
local EventNames = require(ProfileQRCode.Analytics.EventNames)
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 37
    -- upvalues: useTokens (val), useLocalization (val), TextKeys (val), useStyle (val), useLocalUserInfo (val)
    -- upvalues: useCombinedUserName (val), useAnalytics (val), React (val), EventNames (val), View (val)
    -- upvalues: UserTile (val), LayoutMode (val), Foundation (val), StyledTextLabel (val), Button (val)
    -- upvalues: ButtonVariant (val), InputSize (val), FillBehavior (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useLocalization({
        accept = "CommonUI.Controls.Action.Accept",
        dismiss = "CommonUI.Messages.Action.Dismiss",
        notificationRequest = TextKeys.NotificationRequestText,
    })
    local v3 = useStyle()
    local v4 = useLocalUserInfo(a1.userId)
    local v5 = useCombinedUserName(a1.userId)
    local displayName = if v5 == "" then
        if not v4 then "" else v4.displayName or v4.username or ""
    else
        v5 .. " @" .. (v4.username or "")
    local u26 = useAnalytics()
    local v6, u31 = React.useState(false)
    local useEffect = React.useEffect
    local v7 = {a1.userId}

    useEffect(
        function() -- Line: 55; upvalues: u31 (val)
            u31(false)
        end,
        v7
    )

    local useEffect_2 = React.useEffect
    v7 = {a1.userId, u26.fireEvent, a1.notificationQueueSize}

    useEffect_2(
        function() -- Line: 59; upvalues: u26 (val), EventNames (upval), a1 (val)
            u26.fireEvent(
                EventNames.QRPageFriendRequestBannerShown,
                {qrCodeBannerQueueSize = a1.notificationQueueSize}
            )
        end,
        v7
    )

    return React.createElement(
        View,
        {
            ZIndex = 2,
            tag = "col gap-medium size-full-0 auto-y padding-medium stroke-standard stroke-default radius-medium bg-surface-0",
            sizeConstraint = {MaxSize = Vector2.new(640, (1 / 0)), MinSize = Vector2.new(0, 0)},
        },
        {
            HeaderRow = React.createElement(
                View,
                {tag = "row align-y-top gap-medium size-full-0 auto-y", LayoutOrder = 1},
                {
                    AvatarSlot = React.createElement(
                        View,
                        {tag = "no-flex auto-xy", LayoutOrder = 1},
                        {
                            UserTile = React.createElement(
                                UserTile,
                                {
                                    userId = a1.userId,
                                    layoutMode = LayoutMode.compact,
                                    userPresenceType = Foundation.Enums.UserPresence.None,
                                    avatarSize = UDim2.new(0, v1.Size.Size_1000, 0, v1.Size.Size_1000),
                                }
                            ),
                        }
                    ),
                    ContentColumn = React.createElement(
                        View,
                        {tag = "col fill gap-xsmall auto-y", LayoutOrder = 2},
                        {
                            Username = React.createElement(
                                StyledTextLabel,
                                {
                                    layoutOrder = 1,
                                    textWrapped = true,
                                    text = displayName,
                                    fontStyle = v3.Font.Header2,
                                    colorStyle = v3.Theme.TextDefault,
                                    size = UDim2.new(1, 0, 0, v1.Size.Size_500),
                                    automaticSize = Enum.AutomaticSize.Y,
                                    textXAlignment = Enum.TextXAlignment.Left,
                                    textYAlignment = Enum.TextYAlignment.Center,
                                }
                            ),
                            Description = React.createElement(
                                StyledTextLabel,
                                {
                                    layoutOrder = 2,
                                    textWrapped = true,
                                    lineHeight = 1,
                                    text = v2.notificationRequest,
                                    fontStyle = v3.Font.Body,
                                    colorStyle = v3.Theme.TextDefault,
                                    size = UDim2.new(1, 0, 0, v1.Size.Size_700),
                                    automaticSize = Enum.AutomaticSize.Y,
                                    textXAlignment = Enum.TextXAlignment.Left,
                                    textYAlignment = Enum.TextYAlignment.Center,
                                }
                            ),
                            ButtonRow = React.createElement(
                                View,
                                {
                                    tag = "row gap-small size-full-0 auto-y padding-top-large",
                                    LayoutOrder = 3,
                                },
                                {
                                    AcceptSlot = React.createElement(
                                        View,
                                        {tag = "fill auto-xy", LayoutOrder = 1},
                                        {
                                            AcceptButton = React.createElement(
                                                Button,
                                                {
                                                    text = v2.accept,
                                                    variant = ButtonVariant.Emphasis,
                                                    size = InputSize.Small,
                                                    fillBehavior = FillBehavior.Fill,
                                                    isDisabled = v6,
                                                    onActivated = function() -- Line: 129; upvalues: u31 (val), a1 (val)
                                                        u31(true)
                                                        a1.onAccept(a1.userId)
                                                    end,
                                                }
                                            ),
                                        }
                                    ),
                                    DismissSlot = React.createElement(
                                        View,
                                        {tag = "fill auto-xy", LayoutOrder = 2},
                                        {
                                            DismissButton = React.createElement(
                                                Button,
                                                {
                                                    text = v2.dismiss,
                                                    variant = ButtonVariant.Standard,
                                                    size = InputSize.Small,
                                                    fillBehavior = FillBehavior.Fill,
                                                    onActivated = a1.onClose,
                                                }
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end