-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Common.DiagramLayoutView
-- Decompile time: 5.23 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View

return React.memo(function(a1) -- Line: 38; upvalues: Foundation (val), React (val), View (val)
    local layout = a1.layout
    local v1 = Foundation.Hooks.useTokens()
    local v2 = if layout.columnWidth ~= 0.5 then 0 else -v1.Gap.XXLarge
    local createElement = React.createElement
    local v3 = {
        tag = "size-full-0 auto-y",
        padding = {top = layout.topPadding, bottom = layout.bottomPadding},
        onAbsoluteSizeChanged = a1.onSizeChanged,
        testId = a1.testId,
    }
    local v4 = {
        LeftColContainer = React.createElement(
            View,
            {
                tag = {
                    ["auto-y"] = layout.columnWidth ~= nil,
                    ["auto-xy"] = layout.columnWidth == nil,
                },
                Size = if not layout.columnWidth then
                    nil
                else
                    UDim2.new(layout.columnWidth, v2, 0, 0),
                padding = {top = layout.columnTopPadding},
                AnchorPoint = layout.leftAnchor,
                Position = layout.leftPosition,
                scale = layout.columnScale,
                testId = if not a1.testId then nil else a1.testId .. "LeftColumn",
                onAbsoluteSizeChanged = a1.onLeftSizeChanged,
            },
            {LeftCol = a1.left}
        ),
    }
    local createElement_3 = React.createElement
    local v5 = {
        tag = "anchor-top-center",
        Position = UDim2.new(0.5, 0, 0, layout.diagramOffsetY or 0),
        Size = UDim2.fromOffset(layout.diagramSize.X, layout.diagramSize.Y),
        testId = a1.diagramTestId,
    }
    local v6 = {}
    local diagram = if not a1.renderDiagram then
        a1.diagram
    else
        a1.renderDiagram(layout.diagramSize)
    v6.ImageComponent = diagram
    v4.ImageComponentContainer = createElement_3(View, v5, v6)
    v4.RightColContainer = React.createElement(
        View,
        {
            tag = {
                ["auto-y"] = layout.columnWidth ~= nil,
                ["auto-xy"] = layout.columnWidth == nil,
            },
            Size = if not layout.columnWidth then nil else UDim2.new(layout.columnWidth, v2, 0, 0),
            padding = {top = layout.columnTopPadding},
            AnchorPoint = layout.rightAnchor,
            Position = layout.rightPosition,
            scale = layout.columnScale,
            testId = if not a1.testId then nil else a1.testId .. "RightColumn",
            onAbsoluteSizeChanged = a1.onRightSizeChanged,
        },
        {RightCol = a1.right}
    )

    return createElement(View, v3, v4)
end)