-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.GiftSend.GiftSendView
-- Decompile time: 2.52 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local GiftAllowanceView = require(script.Parent.Parent.GiftAllowance.GiftAllowanceView)
local GiftSheetLayoutView = require(script.Parent.Parent.GiftSheetLayout.GiftSheetLayoutView)
local GiftStateView = require(script.Parent.Parent.GiftState.GiftStateView)
local UserInfoPanelView = require(script.Parent.Parent.UserInfoPanel.UserInfoPanelView)
local Button = Foundation.Button
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant

return React.memo(function(a1)
    -- Line: 39
    -- upvalues: React (val), GiftStateView (val), View (val), GiftAllowanceView (val), UserInfoPanelView (val)
    -- upvalues: Button (val), ButtonVariant (val), GiftSheetLayoutView (val)
    local v1
    local allowance = a1.allowance
    local savingsPresentation = a1.savingsPresentation

    if not a1.state then
        v1 = React.createElement(
            View,
            {tag = "col gap-medium size-full-0 auto-y"},
            {
                Allowance = if not allowance then
                    nil
                else
                    React.createElement(
                        View,
                        {tag = "col size-full-0 auto-y", LayoutOrder = 1},
                        {Panel = React.createElement(GiftAllowanceView, allowance)}
                    ),
                UserInfo = React.createElement(
                    View,
                    {tag = "col size-full-0 auto-y", LayoutOrder = 2},
                    {Panel = React.createElement(UserInfoPanelView, a1.userInfoProps)}
                ),
                GiftPresentation = React.createElement(
                    View,
                    {tag = "col size-full-0 auto-y", testId = "gift-send-presentation", LayoutOrder = 3},
                    a1.giftPresentation
                ),
                Savings = if not savingsPresentation then
                    nil
                else
                    React.createElement(
                        View,
                        {
                            tag = "col size-full-0 auto-y padding-top-small",
                            testId = "gift-send-savings",
                            LayoutOrder = 4,
                        },
                        savingsPresentation
                    ),
            }
        )
    else
        v1 = React.createElement(GiftStateView, a1.state)
    end

    return React.createElement(
        GiftSheetLayoutView,
        {
            isOpen = a1.isOpen,
            titleText = a1.titleText,
            onBack = a1.onBack,
            content = v1,
            actions = if not a1.state then
                React.createElement(
                    Button,
                    {
                        testId = "gift-send-buy",
                        text = a1.buyLabel,
                        variant = ButtonVariant.Emphasis,
                        width = UDim.new(1, 0),
                        isLoading = a1.isBuyLoading,
                        isDisabled = a1.isBuyDisabled,
                        onActivated = a1.onBuy,
                    }
                )
            else
                nil,
            captionText = if not a1.state then a1.disclaimerText else nil,
            onClose = a1.onClose,
        }
    )
end)