-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ParticipantEntryRightFrame
-- Decompile time: 4.88 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local memo = React.memo
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local Label = require(AppChat.Components.Label.Label)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local u38 = {shouldShowDots = false}

function u38.onDotsActivated() -- Line: 32
end

function ParticipantEntryRightFrame(a1)
    -- Line: 38
    -- upvalues: Cryo (val), u38 (val), useStyle (val), React (val), Label (val), IconButton (val), IconName (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val), IconSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u38, a1)
    local v2 = useStyle()
    local v3 = v1.style or v2
    local createElement = React.createElement
    local v4 = {
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 0, 1, 0),
    }
    v4[React.Change.AbsoluteSize] = v1[React.Change.AbsoluteSize]
    local v5 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                Padding = UDim.new(0, 22),
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    v5.UIPadding = React.createElement(
        "UIPadding",
        {PaddingLeft = UDim.new(0, 22), PaddingRight = UDim.new(0, 22)}
    )
    v5.label = if not v1.labelText then
        nil
    else
        React.createElement(
            Label,
            {
                layoutOrder = 1,
                backgroundColor3 = v3.Theme.BackgroundContrast.Color,
                backgroundTransparency = v3.Theme.BackgroundContrast.Transparency,
                bodyText = v1.labelText,
            }
        )
    v5.dots = if not v1.shouldShowDots then
        nil
    else
        React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Name = "dots",
                Size = UDim2.new(0, 20, 1, 0),
            },
            {
                Dots = React.createElement(
                    IconButton,
                    {
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        icon = IconName.ThreeDotsHorizontal,
                        onActivated = v1.onDotsActivated,
                        Position = UDim2.fromScale(0.5, 0.5),
                        ref = v1.dotsRef,
                        Size = UDim2.new(0, 36, 0, 36),
                        testId = if not FFlagDebugAppChatEnableDomLocators then nil else v1.testId,
                        size = IconSize.Medium,
                        variant = ButtonVariant.Utility,
                    }
                ),
            }
        )

    return createElement("Frame", v4, v5)
end

return memo(ParticipantEntryRightFrame)