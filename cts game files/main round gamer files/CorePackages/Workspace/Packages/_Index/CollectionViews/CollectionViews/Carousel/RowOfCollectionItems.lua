-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.Carousel.RowOfCollectionItems
-- Decompile time: 3.33 ms

local Parent = script:FindFirstAncestor("CollectionViews").Parent
local React = require(Parent.React)
local ArgCheck = require(Parent.ArgCheck)

return React.memo(function(a1) -- Line: 33; upvalues: React (val), ArgCheck (val); types: a1: table
    return React.createElement(
        React.Fragment,
        nil,
        (React.useMemo(
            function() -- Line: 35; upvalues: a1 (val), React (upval), ArgCheck (upval)
                if a1.numToRender ~= 0 and a1.numItemsForSizing ~= 0 then
                    local numToRender, v1, v2, v3
                    local v4 = a1.startingIndex - 1
                    local v5 = {}
                    local numItemsForSizing = a1.numItemsForSizing
                    local v6 = numItemsForSizing - 1
                    local v7 = math.floor(v6 / numItemsForSizing * a1.columnGap)
                    local v8 = UDim2.new(1 / numItemsForSizing, -v7, 1, 0)
                    local v9 = a1.columnGap
                        + (v7 * numItemsForSizing - a1.columnGap * v6) / v6
                    v5.Layout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Horizontal,
                            Padding = UDim.new(0, v9),
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        }
                    )

                    if v4 > 0 then
                        v5.Padding = React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = 0,
                                Size = UDim2.new(v4 * v8.X.Scale, (v4 - 1) * v9 + v4 * v8.X.Offset, 0, 0),
                            }
                        )
                    end

                    local assert = ArgCheck.assert
                    local v10 = false

                    if 1 <= a1.startingIndex then
                        v10 = a1.startingIndex <= #a1.items
                    end

                    assert(v10)

                    local assert_2 = ArgCheck.assert
                    v10 = false

                    if a1.startingIndex <= a1.endingIndex then
                        v10 = a1.endingIndex <= #a1.items
                    end

                    assert_2(v10)

                    local startingIndex = a1.startingIndex
                    local endingIndex_2 = a1.endingIndex

                    for i = startingIndex, endingIndex_2 do
                        if i >= 1 and i <= #a1.items then
                            v1, v2 = a1.renderItem(a1.items[i], i, v8)
                            numToRender = a1.numToRender
                            v3 = i % numToRender + 1
                            v5[v2 .. tostring(v3)] = v1
                        end
                    end

                    return v5
                end

                return nil
            end,
            {
                a1.columnGap,
                a1.startingIndex,
                a1.endingIndex,
                a1.items,
                a1.numToRender,
                a1.renderItem,
                a1.sideMargin,
                a1.totalItemsOnCanvas,
                a1.numItemsForSizing,
            }
        ))
    )
end)