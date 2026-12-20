-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.BuyMoreRobuxCard
-- Decompile time: 2.65 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ChatCardPriority = require(script.Parent.ChatCardEmphasis.ChatCardPriority)
local useChatCardEmphasis = require(script.Parent.ChatCardEmphasis.useChatCardEmphasis)
local Button = Foundation.Button
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 30
    -- upvalues: useChatCardEmphasis (val), ChatCardPriority (val), React (val), Text (val), View (val), Button (val)
    -- upvalues: InputSize (val), ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local v1 = useChatCardEmphasis(ChatCardPriority.BuyMoreRobux)
    local v2 = React.createElement(
        Text,
        {
            LayoutOrder = 1,
            tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
            Text = a1.title,
        }
    )
    local v3 = React.createElement(
        Text,
        {
            LayoutOrder = 2,
            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
            Text = a1.description,
        }
    )
    local createElement_3 = React.createElement
    local v4 = {
        tag = "col size-full-0 auto-y padding-large stroke-standard stroke-default radius-large gap-large",
        testId = "BuyMoreRobuxCard",
        LayoutOrder = a1.LayoutOrder,
    }
    local v5 = {
        Copy = React.createElement(
            View,
            {LayoutOrder = 1, tag = "col gap-xxsmall size-full-0 auto-y"},
            {Title = v2, Description = v3}
        ),
    }
    local createElement_5 = React.createElement
    local v6 = {}
    local createElement_6 = React.createElement
    local v7 = {
        LayoutOrder = 1,
        testId = "BuyMoreRobuxCard.PrimaryAction",
        text = a1.primaryActionText,
        size = InputSize.Small,
    }
    local SoftEmphasis = if v1 ~= false then ButtonVariant.Emphasis else ButtonVariant.SoftEmphasis
    v7.variant = SoftEmphasis
    v7.fillBehavior = FillBehavior.Fill
    v7.onActivated = a1.onPrimaryAction
    v6.PrimaryAction = createElement_6(Button, v7)
    v6.SecondaryAction = React.createElement(
        Button,
        {
            LayoutOrder = 2,
            testId = "BuyMoreRobuxCard.SecondaryAction",
            text = a1.secondaryActionText,
            size = InputSize.Small,
            variant = ButtonVariant.Standard,
            fillBehavior = FillBehavior.Fill,
            onActivated = a1.onSecondaryAction,
        }
    )
    v5.Actions = createElement_5(
        View,
        {LayoutOrder = 2, tag = "row gap-small size-full-0 auto-y"},
        v6
    )

    return createElement_3(View, v4, v5)
end