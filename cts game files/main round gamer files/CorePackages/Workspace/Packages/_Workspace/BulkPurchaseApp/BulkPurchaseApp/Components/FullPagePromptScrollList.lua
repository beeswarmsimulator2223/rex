-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.FullPagePromptScrollList
-- Decompile time: 2.46 ms

local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local useCursor = (require(Parent.UIBlox)).App.SelectionCursor.useCursor

return function(a1) -- Line: 15; upvalues: useDesignTokens (val), useCursor (val), React (val); types: a1: table
    local v1 = useDesignTokens()
    local v2 = useCursor(UDim.new(0, v1.Radius.Small), v1.Size.Size_200)
    local Size_350 = v1.Size.Size_350
    local v3, u18 = React.useBinding(false)
    local createElement = React.createElement
    local v4 = {
        LayoutOrder = a1.LayoutOrder,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = a1.size,
        ScrollBarThickness = v1.Size.Size_100,
        ScrollBarImageColor3 = v1.Color.Shift.Shift_400.Color3,
        ScrollBarImageTransparency = v1.Color.Shift.Shift_400.Transparency,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(1, -Size_350, 0, 0),
        SelectionImageObject = v2,
        Selectable = v3,
    }

    v4[React.Change.AbsoluteCanvasSize] = function(a1) -- Line: 35; upvalues: u18 (val); types: a1: userdata
        u18(a1.AbsoluteWindowSize.Y < a1.AbsoluteCanvasSize.Y)
    end

    return createElement(
        "ScrollingFrame",
        v4,
        React.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, Size_350)}
        ),
        React.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, v1.Size.Size_600),
            }
        ),
        a1.children
    )
end