-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatCarousel.BuildChatCarouselView
-- Decompile time: 3.85 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(script.Parent.BuildChatCarouselTypes)

local View = Foundation.View

return function(a1) -- Line: 15; upvalues: React (val), View (val)
    local v1
    local v2 = a1.testId or "BuildChatCarousel"
    local cardSize = a1.cardSize
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a1.cards, v4, v5 do
        v1 = ("Card%*"):format(i)
        v3[v1] = (React.createElement(
            View,
            {
                tag = "radius-large clip",
                LayoutOrder = i,
                Size = UDim2.fromOffset(cardSize.X, cardSize.Y),
                testId = ("%*.Card%*"):format(v2, i),
            },
            {
                Content = j.render({
                    isSelected = i == v6.selectedIndex,
                    distanceFromSelected = math.abs(i - v6.selectedIndex),
                }),
            }
        ))
    end

    local createElement = React.createElement
    v5 = {
        tag = "col gap-medium size-full padding-y-medium",
        LayoutOrder = v6.LayoutOrder,
        testId = v2,
    }
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {
        LayoutOrder = 1,
        tag = "fill size-full-0",
        onAbsoluteSizeChanged = v6.onViewportSizeChanged,
        testId = ("%*.Viewport"):format(v2),
    }
    local v9 = {}
    local createElement_3 = React.createElement
    local v10 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    v10[React.Event.InputBegan] = v6.onDragInputBegan
    v9.DragSurface = createElement_3(
        "Frame",
        v10,
        {
            Strip = React.createElement(
                View,
                {
                    tag = "row gap-medium size-full",
                    Position = v6.stripOffset:map(function(a1) -- Line: 54; types: a1: number
                        return UDim2.fromOffset(a1, 0)
                    end),
                },
                v3
            ),
        }
    )
    v7.Viewport = createElement_2(View, v8, v9)

    return createElement(View, v5, v7)
end