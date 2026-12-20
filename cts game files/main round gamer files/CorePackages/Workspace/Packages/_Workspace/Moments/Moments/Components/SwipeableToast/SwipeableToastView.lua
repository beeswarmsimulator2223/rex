-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.SwipeableToast.SwipeableToastView
-- Decompile time: 3.05 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 27; upvalues: React (val); types: a1: table
    local createElement = React.createElement
    local v1 = {
        [React.Tag] = "data-testid=SwipeableToastView",
        ["ref"] = a1.scrollerRef,
        ["Position"] = a1.scrollerPosition,
        ["Size"] = a1.scrollerSize,
        ["CanvasSize"] = a1.canvasSize,
        ["ScrollingEnabled"] = a1.scrollingEnabled,
        ["ScrollingDirection"] = Enum.ScrollingDirection.Y,
        ["ElasticBehavior"] = Enum.ElasticBehavior.Never,
        ["ScrollBarThickness"] = 0,
        ["ClipsDescendants"] = false,
        ["Selectable"] = false,
        ["BackgroundTransparency"] = 1,
        ["BorderSizePixel"] = 0,
        ["ZIndex"] = a1.ZIndex,
    }
    v1[React.Change.CanvasPosition] = a1.onCanvasPositionChanged
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {
        [React.Tag] = "data-testid=SwipeableToastCard",
        ["Position"] = a1.cardPosition,
        ["Size"] = UDim2.fromOffset(a1.cardWidth, 0),
        ["AutomaticSize"] = Enum.AutomaticSize.Y,
        ["Visible"] = a1.cardVisible,
        ["BackgroundTransparency"] = 1,
        ["BorderSizePixel"] = 0,
    }
    v3[React.Change.AbsoluteSize] = a1.onCardSizeChanged
    v2.Card = createElement_2(
        "Frame",
        v3,
        {Content = a1.card}
    )

    return createElement("ScrollingFrame", v1, v2)
end