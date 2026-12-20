-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventsGridLayout
-- Decompile time: 7.86 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Cryo = require(VirtualEvents.Parent.Cryo)
local React = require(VirtualEvents.Parent.React)
local u13 = {numItemsShown = (1 / 0)}
u13.itemPadding = UDim.new(0, 12)

return function(a1) -- Line: 19; upvalues: Cryo (val), u13 (val), React (val); types: a1: table
    local u6 = Cryo.Dictionary.join(u13, a1)
    local useMemo = React.useMemo
    local v1 = {u6.items, u6.numItemsShown}
    local u13_2 = useMemo(
        function() -- Line: 22; upvalues: u6 (val), React (upval)
            local createElement, v1, v2
            local v3 = {}
            local numItemsShown = u6.numItemsShown

            for i = 1, numItemsShown do
                v1 = u6.items[i]
                createElement = React.createElement
                v2 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = i,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
                v3[i] = (createElement(
                    "Frame",
                    v2,
                    {Content = v1}
                ))
            end

            return v3
        end,
        v1
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    Padding = u6.itemPadding,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                }
            ),
            Rows = React.createElement(
                React.Fragment,
                nil,
                (React.useMemo(
                    function() -- Line: 39; upvalues: u13_2 (val), React (upval), u6 (val)
                        local v1, v2, v3, v4
                        local v5 = {}
                        local v6 = #u13_2

                        for i = 1, v6, 2 do
                            v2 = u13_2[i]
                            v3 = u13_2[i + 1]
                            v4 = React.createElement(
                                "Frame",
                                {
                                    BackgroundTransparency = 1,
                                    Size = UDim2.fromScale(1, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    LayoutOrder = i,
                                },
                                {
                                    Layout = React.createElement(
                                        "UIListLayout",
                                        {
                                            Padding = u6.itemPadding,
                                            SortOrder = Enum.SortOrder.LayoutOrder,
                                            FillDirection = Enum.FillDirection.Horizontal,
                                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                        }
                                    ),
                                    CellFrame1 = React.createElement(
                                        "Frame",
                                        {
                                            BackgroundTransparency = 1,
                                            LayoutOrder = 1,
                                            Size = UDim2.new(0.5, -u6.itemPadding.Offset / 2, 0, 0),
                                            AutomaticSize = Enum.AutomaticSize.Y,
                                        },
                                        {
                                            Item = React.createElement(React.Fragment, nil, v2),
                                        }
                                    ),
                                    CellFrame2 = v3
                                        and React.createElement(
                                            "Frame",
                                            {
                                                BackgroundTransparency = 1,
                                                LayoutOrder = 2,
                                                Size = UDim2.new(0.5, -u6.itemPadding.Offset / 2, 0, 0),
                                                AutomaticSize = Enum.AutomaticSize.Y,
                                            },
                                            {
                                                Item = React.createElement(React.Fragment, nil, v3),
                                            }
                                        ),
                                }
                            )
                            v1 = i / 2
                            v5["Row" .. math.ceil(v1)] = v4
                        end

                        return v5
                    end,
                    {u6.items, u13_2}
                ))
            ),
        }
    )
end