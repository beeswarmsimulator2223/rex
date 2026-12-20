-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.GiftAccept.GiftAcceptView
-- Decompile time: 2.13 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local GiftSheetLayoutView = require(script.Parent.Parent.GiftSheetLayout.GiftSheetLayoutView)
local GiftStateView = require(script.Parent.Parent.GiftState.GiftStateView)
local UserInfoPanelView = require(script.Parent.Parent.UserInfoPanel.UserInfoPanelView)
local Button = Foundation.Button
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant

return React.memo(function(a1)
    -- Line: 39
    -- upvalues: React (val), GiftStateView (val), View (val), UserInfoPanelView (val), Button (val)
    -- upvalues: ButtonVariant (val), GiftSheetLayoutView (val)
    return React.createElement(
        GiftSheetLayoutView,
        {
            isOpen = a1.isOpen,
            titleText = a1.titleText,
            content = if not a1.state then
                React.createElement(
                    View,
                    {tag = "col gap-medium size-full-0 auto-y"},
                    {
                        UserInfo = React.createElement(
                            View,
                            {tag = "col size-full-0 auto-y", LayoutOrder = 1},
                            {
                                Panel = React.createElement(UserInfoPanelView, a1.userInfoProps),
                            }
                        ),
                        GiftPresentation = React.createElement(
                            View,
                            {
                                tag = "col size-full-0 auto-y",
                                testId = "gift-accept-presentation",
                                LayoutOrder = 2,
                            },
                            a1.giftPresentation
                        ),
                    }
                )
            else
                React.createElement(GiftStateView, a1.state),
            actions = if not a1.state then
                React.createElement(
                    View,
                    {tag = "row gap-small size-full-0 auto-y"},
                    {
                        Accept = React.createElement(
                            Button,
                            {
                                testId = "gift-accept-accept",
                                LayoutOrder = 1,
                                text = a1.acceptLabel,
                                variant = ButtonVariant.Emphasis,
                                width = UDim.new(0.5, -4),
                                isLoading = a1.isAcceptLoading,
                                isDisabled = a1.isAcceptDisabled,
                                onActivated = a1.onAccept,
                            }
                        ),
                        Reject = React.createElement(
                            Button,
                            {
                                testId = "gift-accept-reject",
                                LayoutOrder = 2,
                                text = a1.rejectLabel,
                                variant = ButtonVariant.Alert,
                                width = UDim.new(0.5, -4),
                                isLoading = a1.isRejectLoading,
                                isDisabled = a1.isRejectDisabled,
                                onActivated = a1.onReject,
                            }
                        ),
                    }
                )
            else
                nil,
            captionText = if not a1.state then a1.disclaimerText else nil,
            onClose = a1.onClose,
        }
    )
end)