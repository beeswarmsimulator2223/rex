-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ItemDetails.ItemDetails.ItemInfoList
-- Decompile time: 3.45 ms

local Parent = script:FindFirstAncestor("ItemDetails").Parent
local React = require(Parent.React)
local ItemInfoRow = require(script.Parent.ItemInfoRow)
local Cryo = require(Parent.Cryo)

return function(a1) -- Line: 42; upvalues: React (val), Cryo (val), ItemInfoRow (val); types: a1: table
    local join, v1
    local v2 = {
        layout = React.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
            }
        ),
    }
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in a1.rowData, v3, v4 do
        join = Cryo.Dictionary.join
        v1 = {LayoutOrder = i, hideDivider = next(v5.rowData, i) == nil}

        table.insert(v2, (React.createElement(ItemInfoRow, (join(j, v1)))))
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(1, 0),
            LayoutOrder = v5.LayoutOrder,
        },
        v2
    )
end