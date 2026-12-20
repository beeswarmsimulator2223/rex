-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ChatInputBoxDisabled
-- Decompile time: 6.78 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useCountdownBinding = (require(Parent.InterventionShared)).Hooks.useCountdownBinding
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Interactable = UIBlox.Core.Control.Interactable
local u32 = {bodyText = "Chat Disabled", defaultCountdownString = ""}

function u32.onActivated() -- Line: 29
end

u32.contentVerticalAlignment = Enum.VerticalAlignment.Top

return function(a1)
    -- Line: 33
    -- upvalues: Cryo (val), u32 (val), Foundation (val), useCountdownBinding (val), React (val), Interactable (val)
    -- upvalues: ImageSetLabel (val), Images (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.union(u32, a1)
    local v2 = Foundation.Hooks.useTokens()
    local v3 = useCountdownBinding(v1.endTimestamp, v1.defaultCountdownString)
    local Center = if v1.contentVerticalAlignment ~= Enum.VerticalAlignment.Center then
        if v1.contentVerticalAlignment ~= Enum.VerticalAlignment.Bottom then
            Enum.TextYAlignment.Top
        else
            Enum.TextYAlignment.Bottom
    else
        Enum.TextYAlignment.Center
    local createElement = React.createElement
    local v4 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    v4[React.Event.Activated] = v1.onActivated
    v4.ref = v1.navigationTargetRef

    return createElement(
        Interactable,
        v4,
        {
            uiListLayout = React.createElement(
                "UIListLayout",
                {
                    Padding = UDim.new(0, v2.Gap.Small),
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = v1.contentVerticalAlignment,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            disabledText = React.createElement(
                Foundation.Text,
                {
                    BackgroundTransparency = 1,
                    TextWrapped = false,
                    tag = "fill",
                    LayoutOrder = 1,
                    Size = UDim2.new(0, 0, 1, 0),
                    Text = v1.bodyText,
                    fontStyle = Cryo.Dictionary.join(
                        v2.Typography.BodyLarge,
                        {FontSize = v1.contentSize}
                    ),
                    TextSize = v1.contentSize,
                    textStyle = v2.Color.System.Alert,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Center,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
            countdownText = if v1.endTimestamp == nil then
                nil
            else
                React.createElement(
                    Foundation.Text,
                    {
                        BackgroundTransparency = 1,
                        TextWrapped = false,
                        LayoutOrder = 2,
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2.new(0, 0, 1, 0),
                        Text = v3,
                        fontStyle = Cryo.Dictionary.join(
                            v2.Typography.BodyLarge,
                            {FontSize = v1.contentSize}
                        ),
                        TextSize = v1.contentSize,
                        textStyle = v2.Color.Content.Emphasis,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Center,
                    }
                ),
            icon = React.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 3,
                    Size = UDim2.new(0, v1.contentSize, 0, v1.contentSize),
                    ImageColor3 = v2.Color.System.Alert.Color3,
                    ImageTransparency = v2.Color.System.Alert.Transparency,
                    Image = Images["icons/status/error_large"],
                }
            ),
        }
    )
end