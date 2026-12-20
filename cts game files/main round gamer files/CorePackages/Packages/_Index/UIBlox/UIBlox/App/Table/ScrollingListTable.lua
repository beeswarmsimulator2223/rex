-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Table.ScrollingListTable
-- Decompile time: 3.26 ms

local Parent = script.Parent.Parent.Parent
local Core = Parent.Core
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local VirtualizedList = require(Parent_2.VirtualizedList).VirtualizedList
local Cryo = require(Parent_2.Cryo)
local withStyle = require(Core.Style.withStyle)
local u20 = {selectable = true}
u20.size = UDim2.fromScale(1, 1)

return function(a1)
    -- Line: 39
    -- upvalues: withStyle (val), Cryo (val), u20 (val), React (val), VirtualizedList (val)
    -- types: a1: table
    return withStyle(function(a1_2)
        -- Line: 40
        -- upvalues: Cryo (upval), u20 (upval), a1 (val), React (upval), VirtualizedList (upval)
        local createElement_2, v1, v2, v3, v4
        local v5 = Cryo.Dictionary.join(u20, a1)
        local v6 = {}
        local cells = v5.cells
        local v7 = a1_2

        for i, v in ipairs(cells) do
            v4 = "Cell " .. i
            createElement_2 = React.createElement
            v1 = {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = i,
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Name = v4,
            }
            v2 = {Content = v}
            v3 = i < #cells
                and React.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        ZIndex = 100,
                        Size = UDim2.new(1, -24, 0, 1),
                        Position = UDim2.new(0, 24, 1, -1),
                        BackgroundColor3 = v7.Theme.Divider.Color,
                        BackgroundTransparency = v7.Theme.Divider.Transparency,
                    }
                )
                or nil
            v2.Divider = v3
            v6[v4] = (createElement_2("Frame", v1, v2))
        end

        return React.createElement(
            VirtualizedList,
            {
                Size = v5.size,
                data = v6,
                renderItem = function(a1) -- Line: 70
                    return a1.item
                end,
                getItemCount = function(a1) -- Line: 73; upvalues: cells (val)
                    return #cells
                end,
                getItem = function(a1, a2) -- Line: 76; types: a2: number
                    return a1["Cell " .. tostring(a2)]
                end,
                keyExtractor = function(a1, a2) -- Line: 80; types: a2: number
                    return "Cell " .. tostring(a2)
                end,
                style = {
                    BackgroundTransparency = 1,
                    ScrollBarThickness = 0,
                    AnchorPoint = v5.anchorPoint,
                    Position = v5.position,
                    LayoutOrder = v5.layoutOrder,
                    Name = v5.Name or "ListTable",
                    Selectable = v5.selectable,
                },
                contentContainerStyle = {BackgroundTransparency = 1},
            }
        )
    end)
end