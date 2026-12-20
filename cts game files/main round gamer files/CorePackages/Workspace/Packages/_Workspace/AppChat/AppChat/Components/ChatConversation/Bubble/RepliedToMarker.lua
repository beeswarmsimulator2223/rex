-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Bubble.RepliedToMarker
-- Decompile time: 1.89 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local ChatBubbleEnum = require(script.Parent.ChatBubbleEnum)
local Foundation = require(Parent.Foundation)
local u20 = {isIncoming = false}

function RepliedToMarker(a1)
    -- Line: 32
    -- upvalues: Cryo (val), u20 (val), React (val), Foundation (val), ChatBubbleEnum (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.union(u20, a1)
    local createElement = React.createElement
    local View = Foundation.View
    local v2 = {
        tag = "bg-shift-400 self-stretch",
        BorderSizePixel = 0,
        Size = UDim2.new(0, ChatBubbleEnum.REPLIED_TO_MARKER_WIDTH, 0, 0),
    }
    local v3 = if not v1.isIncoming then Vector2.new(1, 0) else Vector2.new(0, 0)
    v2.AnchorPoint = v3
    v2.LayoutOrder = v1.layoutOrder

    return createElement(
        View,
        v2,
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
        }
    )
end

return React.memo(RepliedToMarker)