-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.BarOnTopScrollingFrame
-- Decompile time: 2.82 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local v1 = Roact.PureComponent:extend("BarOnTopScrollingFrame")
local strictInterface = t.strictInterface
local v2 = {
    Size = t.UDim2,
    Position = t.optional(t.UDim2),
    CanvasSize = t.UDim2,
    ScrollingEnabled = t.optional(t.boolean),
}
v2[Roact.Children] = t.table
v2.onCanvasPositionChanged = t.optional(t.callback)
v2.scrollingFrameRef = t.optional(t.table)
v1.validateProps = strictInterface(v2)
v1.defaultProps = {ScrollingEnabled = true}

function v1.init(a1) -- Line: 26
    a1.state = {CanvasPosition = Vector2.new(0, 0)}
end

function v1.render(a1) -- Line: 32; upvalues: Roact (val)
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Size = a1.props.Size,
        Position = a1.props.Position,
    }
    local v2 = {}
    local createElement_2 = Roact.createElement
    local v3 = {
        CanvasPosition = a1.state.CanvasPosition,
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 8, 1, 0),
        CanvasSize = a1.props.CanvasSize - UDim2.new(0, 8, 0, 0),
        ScrollBarThickness = 8,
        BorderSizePixel = 0,
        ZIndex = 2,
        Position = UDim2.new(1, -8, 0, 0),
        ScrollingEnabled = a1.props.ScrollingEnabled,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Selectable = false,
    }
    v3[Roact.Ref] = a1.props.scrollingFrameRef

    v3[Roact.Change.CanvasPosition] = function(a1_2) -- Line: 52; upvalues: a1 (val)
        a1:setState({CanvasPosition = a1_2.CanvasPosition})

        if a1.props.onCanvasPositionChanged then
            a1.props.onCanvasPositionChanged(a1_2)
        end
    end

    v2.DisplayScrollingFrame = createElement_2("ScrollingFrame", v3)
    local createElement_3 = Roact.createElement
    v3 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -8, 1, 0),
        CanvasSize = a1.props.CanvasSize - UDim2.new(0, 8, 0, 0),
        CanvasPosition = a1.state.CanvasPosition,
        ScrollBarThickness = 0,
        BorderSizePixel = 0,
        ClipsDescendants = false,
        ScrollingEnabled = a1.props.ScrollingEnabled,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        Selectable = false,
    }

    v3[Roact.Change.CanvasPosition] = function(a1_2) -- Line: 73; upvalues: a1 (val)
        a1:setState({CanvasPosition = a1_2.CanvasPosition})
    end

    v2.ContentsScrollingFrame = createElement_3(
        "ScrollingFrame",
        v3,
        {
            Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 8, 1, 0)},
                a1.props[Roact.Children]
            ),
        }
    )

    return createElement("Frame", v1, v2)
end

return v1