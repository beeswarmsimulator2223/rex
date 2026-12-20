-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.ScrollingAppCarousel.AppCarousel
-- Decompile time: 1.57 ms

local Parent = (script:FindFirstAncestor("AppBlox")).Parent
local Roact = require(Parent.Roact)
local v1 = Roact.PureComponent:extend("AppCarousel")

function v1.render(a1) -- Line: 9; upvalues: Roact (val)
    local carouselHeight = a1.props.carouselHeight
    local canvasWidth = a1.props.canvasWidth
    local items = a1.props.items
    local onChangeCanvasPosition = a1.props.onChangeCanvasPosition
    local onRefCallback = a1.props.onRefCallback
    local canvasPosition = a1.props.canvasPosition
    local v1 = not a1.props.scrollingAnimationActive
    local shouldExpandToFitContentHeight = a1.props.shouldExpandToFitContentHeight

    return Roact.createElement(
        "ScrollingFrame",
        {
            Size = UDim2.new(1, 0, 0, carouselHeight),
            AutomaticSize = if not shouldExpandToFitContentHeight then nil else Enum.AutomaticSize.Y,
            ScrollBarThickness = 0,
            BackgroundTransparency = 1,
            ClipsDescendants = false,
            CanvasSize = UDim2.new(0, canvasWidth, 0, carouselHeight),
            AutomaticCanvasSize = if not shouldExpandToFitContentHeight then nil else Enum.AutomaticSize.Y,
            CanvasPosition = canvasPosition,
            ScrollingEnabled = v1,
            ScrollingDirection = Enum.ScrollingDirection.X,
            ElasticBehavior = Enum.ElasticBehavior.Always,
            Selectable = false,
            [Roact.Change.CanvasPosition] = onChangeCanvasPosition,
            [Roact.Ref] = onRefCallback,
        },
        items
    )
end

return v1