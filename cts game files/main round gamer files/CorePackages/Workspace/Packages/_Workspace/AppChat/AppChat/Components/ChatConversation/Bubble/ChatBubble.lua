-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Bubble.ChatBubble
-- Decompile time: 4.04 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Object = require(Parent.LuauPolyfill).Object
local Cryo = require(Parent.Cryo)
local ChatBubbleEnum = require(script.Parent.ChatBubbleEnum)
local Foundation = require(Parent.Foundation)
local useCursor = Foundation.Hooks.useCursor
local u26 = {
    contentWidth = 0,
    isIncoming = false,
    isRepliedTo = false,
    imageTransparency = 0,
    padding = 0,
    hasTail = false,
}
u26.imageColor = Color3.new(0, 0, 0)

function u26.onAbsoluteSizeChanged(a1) -- Line: 35
end

function u26.setContentWidth(a1) -- Line: 36; types: a1: number
end

function u26.handleEvent(a1) -- Line: 37
end

u26.containerChildren = {}

function ChatBubble(a1)
    -- Line: 49
    -- upvalues: useCursor (val), Foundation (val), Cryo (val), u26 (val), ChatBubbleEnum (val), React (val)
    -- upvalues: Object (val)
    -- types: a1: table
    local v1 = useCursor(Foundation.Enums.CursorType.RoundedRect)
    local u12 = Cryo.Dictionary.union(u26, a1)
    local u21 = UDim.new(0, u12.padding or u26.padding)
    local TAIL_WIDTH = ChatBubbleEnum.TAIL_WIDTH
    local v2 = TAIL_WIDTH
        + (if not u12.isRepliedTo then
            0
        else
            ChatBubbleEnum.REPLIED_TO_MARKER_WIDTH + ChatBubbleEnum.REPLIED_TO_MARKER_GAP)
    local v3 = if not u12.isIncoming then
        UDim2.new(1, -v2, 0, 0)
    else
        UDim2.new(0, v2, 0, 0)
    local BUBBLE = ChatBubbleEnum.BUBBLE

    if u12.hasTail then
        BUBBLE = if not u12.isIncoming then
            ChatBubbleEnum.SENT_BUBBLE_WITH_TAIL
        else
            ChatBubbleEnum.RECEIVED_BUBBLE_WITH_TAIL
    end

    local useCallback = React.useCallback
    local v4 = {u12.onAbsoluteSizeChanged}
    local v5 = useCallback(
        function(a1) -- Line: 70; upvalues: u12 (val)
            u12.onAbsoluteSizeChanged(a1)
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v6 = {u12.setContentWidth}
    local v7 = useCallback_2(
        function(a1) -- Line: 74; upvalues: u12 (val), u21 (val)
            u12.setContentWidth(a1.AbsoluteContentSize.X + u21.Offset * 2)
        end,
        v6
    )
    local createElement = React.createElement
    local v8 = {
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.new(0, u12.contentWidth, 0, 0),
    }
    local v9 = u12.isIncoming and Vector2.new(0, 0) or Vector2.new(1, 0)
    v8.AnchorPoint = v9
    v8.BackgroundTransparency = 1
    v8.ImageColor3 = u12.imageColor
    v8.Image = BUBBLE
    v8.ScaleType = Enum.ScaleType.Slice
    v8.SliceCenter = ChatBubbleEnum.SLIDE_CENTER
    v8.ImageTransparency = u12.imageTransparency
    v8.Position = v3
    v8.Selectable = not u12.hasTail
    v8.SelectionImageObject = v1
    v8[React.Change.AbsoluteSize] = v5

    return createElement(
        "ImageLabel",
        v8,
        Object.assign(
            table.clone(u12.containerChildren),
            {
                ["$margin"] = React.createElement(
                    "UIPadding",
                    {
                        PaddingBottom = u21,
                        PaddingTop = u21,
                        PaddingRight = u21,
                        PaddingLeft = u21,
                    }
                ),
                ["$layout"] = React.createElement(
                    "UIListLayout",
                    {[React.Change.AbsoluteContentSize] = v7}
                ),
            }
        )
    )
end

return React.memo(ChatBubble)