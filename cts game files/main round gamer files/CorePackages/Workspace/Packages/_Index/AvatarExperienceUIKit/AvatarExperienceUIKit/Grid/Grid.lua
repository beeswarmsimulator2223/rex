-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.Grid.Grid
-- Decompile time: 4.75 ms

local v1
local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local mutedError = require(Parent.Loggers).mutedError
local u18 = game:DefineFastFlag("AXDebugGridShouldErrorOnInvalidRowCount", false)
local FFlagAXGridKeepPlaceholderTileOnLoad = require(Parent.AvatarExperienceFlags).FFlagAXGridKeepPlaceholderTileOnLoad

local function GridRow(a1)
    -- Line: 24
    -- upvalues: React (val), FFlagAXGridKeepPlaceholderTileOnLoad (val)
    -- types: a1: table
    local v1, v2
    local v3 = {
        GridRowLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a1.items, v4, v5 do
        v1 = ("item-%*-%*"):format(v6.getItemId(j), i)
        v2 = nil

        if FFlagAXGridKeepPlaceholderTileOnLoad and v6.getItemKey then
            v2 = v1
            v1 = v6.getItemKey(j, i)
        end

        v3[v1] = (React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Name = v2,
                Size = UDim2.new(UDim.new(1 / v6.itemsPerRow, 0), UDim.new(0, 0)),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = i,
            },
            {
                Padding = React.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = UDim.new(0, v6.gapHorizontal / 2),
                        PaddingRight = UDim.new(0, v6.gapHorizontal / 2),
                    }
                ),
                Content = v6.renderItem({
                    item = j,
                    index = (v6.rowIndex - 1) * v6.itemsPerRow + i,
                    gridInformation = {row = v6.rowIndex, column = (i - 1) % v6.itemsPerRow + 1},
                }),
            }
        ))
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = v6.LayoutOrder,
        },
        v3
    )
end

return (React.forwardRef(function(a1, a2)
    -- Line: 95
    -- upvalues: u18 (val), mutedError (val), React (val), GridRow (val), FFlagAXGridKeepPlaceholderTileOnLoad (val)
    -- types: a1: table
    local v1, v2, v3
    local itemsPerRow = if not (a1.itemsPerRow <= 0) then a1.itemsPerRow else 1

    if u18 and a1.itemsPerRow <= 0 then
        mutedError((("itemsPerRow must be a positive number greater than 0, received %*"):format(itemsPerRow)))
    end

    local v4 = a1.gapVertical or 0
    local v5 = a1.gapHorizontal or 0
    local v6 = math.ceil(#a1.items / itemsPerRow)
    local v7 = {
        GridLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, v4),
            }
        ),
    }
    v7.Padding = React.createElement(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, -v5 / 2),
            PaddingRight = UDim.new(0, -v5 / 2),
        }
    )
    local v8 = a1

    for i = 1, v6 do
        v1 = (i - 1) * itemsPerRow + 1
        v2 = {}

        table.move(v8.items, v1, v1 + itemsPerRow - 1, v1, v2)

        v3 = "row-" .. tostring(i)
        v7[v3] = (React.createElement(
            GridRow,
            {
                items = v2,
                itemsPerRow = itemsPerRow,
                renderItem = v8.renderItem,
                getItemId = v8.getItemId,
                getItemKey = if not FFlagAXGridKeepPlaceholderTileOnLoad then nil else v8.getItemKey,
                LayoutOrder = i,
                gapHorizontal = v5,
                rowIndex = i,
            }
        ))
    end

    local createElement_4 = React.createElement
    local v9 = {BackgroundTransparency = 1, BorderSizePixel = 0}
    local Size = v8.Size or UDim2.fromScale(1, 1)
    v9.Size = Size
    v9.AutomaticSize = v8.AutomaticSize
    v9.LayoutOrder = v8.LayoutOrder
    v9.ref = v10

    return createElement_4("Frame", v9, v7)
end))