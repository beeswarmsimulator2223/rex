-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.MessageLayoutContainer.BottomLockedScrollView
-- Decompile time: 2.97 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(ChatUIPrimitives.Types)

local function isNearBottom(a1) -- Line: 12; types: a1: userdata
    local Y = a1.AbsoluteWindowSize.Y
    local Y_2 = a1.AbsoluteCanvasSize.Y

    if Y_2 <= Y then
        return true
    end

    return 0.9 <= a1.CanvasPosition.Y / (Y_2 - Y)
end

return React.memo(function(a1) -- Line: 33; upvalues: React (val), Foundation (val); types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(true)
    local onScroll = a1.onScroll
    local v1 = {onScroll}
    local v2 = React.useCallback(
        function(a1) -- Line: 38; upvalues: u8 (val), onScroll (val); types: a1: userdata
            local Y = a1.AbsoluteWindowSize.Y
            local Y_2 = a1.AbsoluteCanvasSize.Y
            u8.current = if not (Y_2 <= Y) then
                0.9 <= a1.CanvasPosition.Y / (Y_2 - Y)
            else
                true

            if onScroll and not u8.current then
                onScroll()
            end
        end,
        v1
    )
    local v3 = React.useCallback(
        function(a1) -- Line: 46; upvalues: u8 (val); types: a1: userdata
            if u8.current then
                a1.CanvasPosition = Vector2.new(0, 9007199254740992)
            end
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 53; upvalues: u4 (val)
            local current = u4.current

            if current then
                current.CanvasPosition = Vector2.new(0, 9007199254740992)
            end
        end,
        {}
    )

    local children = a1.children

    if a1.contentPadding then
        children = {
            paddedContent = React.createElement(
                Foundation.View,
                {
                    tag = "auto-y",
                    Size = UDim2.fromScale(1, 0),
                    padding = a1.contentPadding,
                },
                a1.children
            ),
        }
    end

    local createElement_2 = React.createElement
    local ScrollView = Foundation.ScrollView
    local v4 = {tag = "fill", scrollBarVisibility = "Auto"}
    local Size = a1.Size or UDim2.fromScale(1, 1)
    v4.Size = Size
    v4.scrollingFrameRef = u4
    v4.selection = if not a1.selectableRows then nil else {Selectable = false}
    v4.scroll = {
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.fromScale(0, 0),
    }
    v4.onCanvasPositionChanged = v2
    v4.onAbsoluteCanvasSizeChanged = v3

    return createElement_2(ScrollView, v4, children)
end)