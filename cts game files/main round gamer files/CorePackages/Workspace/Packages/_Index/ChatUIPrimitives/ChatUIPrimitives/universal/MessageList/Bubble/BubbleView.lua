-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.Bubble.BubbleView
-- Decompile time: 2.09 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(script.Parent.Types)

local Sizing = require(script.Parent.Parent.Parent.Sizing)
local indexBindable = Foundation.Utility.indexBindable

return React.forwardRef(function(a1, a2)
    -- Line: 25
    -- upvalues: Sizing (val), React (val), indexBindable (val), Foundation (val)
    -- types: a1: table
    local bubble = Sizing.useSizing().bubble
    local paddingX = bubble.paddingX
    local paddingY = bubble.paddingY
    local minHeight = bubble.minHeight
    local contentMaxWidth = bubble.contentMaxWidth
    local cornerRadii = a1.cornerRadii

    return React.createElement(
        Foundation.View,
        {
            tag = "col align-y-center auto-xy",
            backgroundStyle = a1.backgroundStyle,
            cornerRadius = React.useMemo(
                function() -- Line: 33; upvalues: indexBindable (upval), cornerRadii (val)
                    return {
                        topLeft = indexBindable(cornerRadii, "topLeft"),
                        topRight = indexBindable(cornerRadii, "topRight"),
                        bottomLeft = indexBindable(cornerRadii, "bottomLeft"),
                        bottomRight = indexBindable(cornerRadii, "bottomRight"),
                    }
                end,
                {cornerRadii}
            ),
            padding = React.useMemo(
                function() -- Line: 42; upvalues: paddingY (val), paddingX (val)
                    return {
                        top = UDim.new(0, paddingY),
                        bottom = UDim.new(0, paddingY),
                        left = UDim.new(0, paddingX),
                        right = UDim.new(0, paddingX),
                    }
                end,
                {paddingX, paddingY}
            ),
            sizeConstraint = React.useMemo(
                function() -- Line: 55; upvalues: minHeight (val), paddingY (val), contentMaxWidth (val)
                    return {
                        MinSize = Vector2.new(0, (math.max(0, minHeight - paddingY * 2))),
                        MaxSize = Vector2.new(contentMaxWidth, (1 / 0)),
                    }
                end,
                {minHeight, paddingY, contentMaxWidth}
            ),
            LayoutOrder = a1.LayoutOrder,
            Visible = a1.Visible,
            testId = a1.testId,
            ref = a2,
        },
        a1.children
    )
end)