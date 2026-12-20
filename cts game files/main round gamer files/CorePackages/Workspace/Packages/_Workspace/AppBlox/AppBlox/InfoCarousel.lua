-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.InfoCarousel
-- Decompile time: 3.69 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local InfoCarouselCell = require(script.Parent.InfoCarouselCell)

return function(a1)
    -- Line: 18
    -- upvalues: useDesignTokens (val), React (val), InfoCarouselCell (val)
    -- types: a1: table
    local v1
    local v2 = useDesignTokens()
    local padding = a1.padding or v2.Size.Size_600
    local v3, u10 = React.useBinding(0)
    local v4 = {}

    for i, j in a1.data do
        v1 = "Cell" .. i
        v4[v1] = (React.createElement(
            InfoCarouselCell,
            {
                LayoutOrder = i * 2,
                headerText = j.headerText,
                bodyText = j.bodyText,
                icon = j.icon,
                iconSize = a1.iconSize,
                onActivated = j.onActivated,
                padding = a1.cellPadding,
            }
        ))

        if i < #a1.data then
            v1 = "Divider" .. i
            v4[v1] = (React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    LayoutOrder = i * 2 + 1,
                    Size = v3:map(function(a1) -- Line: 42; types: a1: number
                        return UDim2.fromOffset(1, a1 / 2)
                    end),
                    BorderColor3 = v2.Color.Stroke.Emphasis.Color3,
                    BackgroundTransparency = v2.Color.Stroke.Emphasis.Transparency,
                }
            ))
        end
    end

    local createElement = React.createElement
    local v5 = {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        AutomaticCanvasSize = Enum.AutomaticSize.XY,
        BackgroundTransparency = 1,
        LayoutOrder = a1.LayoutOrder,
        ScrollingDirection = Enum.ScrollingDirection.X,
        ScrollBarThickness = 0,
        ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
    }

    v5[React.Change.AbsoluteSize] = function(a1) -- Line: 24; upvalues: u10 (val)
        u10(a1.AbsoluteSize.Y)
    end

    return createElement(
        "ScrollingFrame",
        v5,
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, padding),
                }
            ),
            Cells = React.createElement(
                React.Fragment,
                {},
                v4
            ),
        }
    )
end