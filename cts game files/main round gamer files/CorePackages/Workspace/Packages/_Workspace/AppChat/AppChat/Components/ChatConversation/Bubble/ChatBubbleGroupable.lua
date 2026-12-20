-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Bubble.ChatBubbleGroupable
-- Decompile time: 7.80 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local ChatBubbleEnum = require(script.Parent.ChatBubbleEnum)
local getChatBubbleCornerRadii = require(script.Parent.getChatBubbleCornerRadii)
local Foundation = require(Parent.Foundation)
local Image = Foundation.Image
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local FFlagAppChatNativeFoundationCornerRadii = require(AppChat.Flags.FFlagAppChatNativeFoundationCornerRadii)
local u33 = {layoutOrder = 0, padding = 0, alignment = Enum.HorizontalAlignment.Right}
u33.children = {}
u33.imageStyle = {Transparency = 0, Color3 = Color3.new(0, 0, 0)}

function u33.onAbsoluteSizeChanged(a1) -- Line: 31; types: a1: userdata
end

u33.position = UDim2.new(0, 0, 0, 0)

function u33.setContentWidth(a1) -- Line: 34; types: a1: number
end

u33.variant = ChatBubbleEnum.BUBBLE_VARIANTS.SINGLE

function ChatBubbleGroupable(a1)
    -- Line: 38
    -- upvalues: Cryo (val), u33 (val), useTokens (val), React (val), View (val)
    -- upvalues: FFlagAppChatNativeFoundationCornerRadii (val), getChatBubbleCornerRadii (val), ChatBubbleEnum (val)
    -- upvalues: Image (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.union(u33, a1)
    local v2 = v1.alignment == Enum.HorizontalAlignment.Left
    local Size_500 = (useTokens()).Size.Size_500
    local v3 = React.createElement(
        View,
        {tag = "size-0 auto-xy", BackgroundTransparency = 1, padding = v1.padding},
        v1.children
    )

    if FFlagAppChatNativeFoundationCornerRadii then
        return React.createElement(
            View,
            {
                AutomaticSize = Enum.AutomaticSize.XY,
                backgroundStyle = v1.imageStyle,
                cornerRadius = getChatBubbleCornerRadii(v1.variant, v2, Size_500),
                Position = v1.position,
                LayoutOrder = v1.layoutOrder,
                onAbsoluteSizeChanged = v1.onAbsoluteSizeChanged,
            },
            v3
        )
    end

    local GROUPED_RECEIVED_BUBBLES = if not v2 then
        ChatBubbleEnum.GROUPED_OUTGOING_BUBBLES
    else
        ChatBubbleEnum.GROUPED_RECEIVED_BUBBLES

    return React.createElement(
        Image,
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Image = if v1.variant ~= ChatBubbleEnum.BUBBLE_VARIANTS.SINGLE then
                if v1.variant ~= ChatBubbleEnum.BUBBLE_VARIANTS.TOP then
                    if v1.variant ~= ChatBubbleEnum.BUBBLE_VARIANTS.BOTTOM then
                        GROUPED_RECEIVED_BUBBLES.BUBBLE_MIDDLE
                    else
                        GROUPED_RECEIVED_BUBBLES.BUBBLE_BOTTOM
                else
                    GROUPED_RECEIVED_BUBBLES.BUBBLE_TOP
            else
                ChatBubbleEnum.GROUPED_BUBBLE_SINGLE,
            ScaleType = Enum.ScaleType.Slice,
            slice = {center = ChatBubbleEnum.GROUPED_BUBBLE_SLICE_CENTER},
            imageStyle = v1.imageStyle,
            Position = v1.position,
            LayoutOrder = v1.layoutOrder,
            onAbsoluteSizeChanged = v1.onAbsoluteSizeChanged,
        },
        v3
    )
end

return React.memo(ChatBubbleGroupable)