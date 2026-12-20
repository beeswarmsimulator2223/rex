-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiAssociatedItemsRow
-- Decompile time: 15.40 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local View = Foundation.View
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: getSduiComponentWrapper (val), React (val), View (val)
    -- types: a1: table
    local v1, v2
    local layoutOrder = a1.layoutOrder
    local v3 = {}

    for i, j in a1.items do
        v1 = getSduiComponentWrapper(j)
        v2 = ("Item_$%*"):format(i)
        v3[v2] = (React.createElement(
            v1,
            {
                componentConfig = j,
                sduiContext = a1.sduiContext,
                parentAnalyticsContext = a1.analyticsContext,
                extraLocalProps = {index = i, layoutOrder = i},
                debugName = ("AssociatedItemsRow-Item-$%*"):format(i),
            }
        ))
    end

    return React.createElement(
        View,
        {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = layoutOrder},
        {
            ItemsScroll = React.createElement(
                "ScrollingFrame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    ClipsDescendants = false,
                    ScrollBarThickness = 0,
                    Selectable = false,
                    AutomaticCanvasSize = Enum.AutomaticSize.X,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    ElasticBehavior = Enum.ElasticBehavior.Always,
                    ScrollingDirection = Enum.ScrollingDirection.X,
                },
                {
                    ItemsRow = React.createElement(
                        View,
                        {tag = "row gap-small auto-xy size-full-0"},
                        v3
                    ),
                }
            ),
            Footer = a1.footerComponent,
        }
    )
end)