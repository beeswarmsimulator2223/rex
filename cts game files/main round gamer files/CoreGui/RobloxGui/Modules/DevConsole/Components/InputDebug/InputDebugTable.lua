-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.InputDebug.InputDebugTable
-- Decompile time: 6.98 ms

local CorePackages = game:GetService("CorePackages")
require(CorePackages.Packages.React)

local Roact = require(CorePackages.Packages.Roact)
local Parent = script.Parent.Parent
local CellLabel = require(Parent.CellLabel)
local HeaderButton = require(Parent.HeaderButton)
local Constants = require(script.Parent.Parent.Parent.Constants)
local InputDebugConstants = require(script.Parent.InputDebugConstants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = InputDebugConstants.LineColor
local CellPadding = InputDebugConstants.CellPadding
local HeaderFrameHeight = InputDebugConstants.HeaderFrameHeight
local EntryFrameHeight = InputDebugConstants.EntryFrameHeight

local function columnOffsets(a1) -- Line: 26; types: a1: table
    local v1 = {}
    local v2 = 0

    for i, v in ipairs(a1) do
        table.insert(v1, v2)

        v2 = v2 + v
    end

    return v1
end

local function verticalLines(a1, a2)
    -- Line: 36
    -- upvalues: LineWidth (val), Roact (val), LineColor (val)
    -- types: a1: table, a2: number?
    local v1
    local v2 = {}
    local v3 = if a2 == nil then
        UDim2.new(0, LineWidth, 1, 0)
    else
        UDim2.fromOffset(LineWidth, a2)
    local v4 = #a1

    for i = 2, v4 do
        v1 = string.format("VerticalLine_%d", i)
        v2[v1] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = v3,
                Position = UDim2.fromScale(a1[i], 0),
                BackgroundColor3 = LineColor,
            }
        ))
    end

    return v2
end

local function horizontalLine(a1, a2)
    -- Line: 50
    -- upvalues: Roact (val), LineWidth (val), LineColor (val)
    -- types: a1: number, a2: number
    return Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, LineWidth),
            Position = UDim2.new(0, 0, a1, a2),
            BackgroundColor3 = LineColor,
        }
    )
end

return function(a1)
    -- Line: 59
    -- upvalues: Roact (val), verticalLines (val), HeaderFrameHeight (val), HeaderButton (val), CellPadding (val)
    -- upvalues: horizontalLine (val), LineWidth (val), InputDebugConstants (val), EntryFrameHeight (val)
    -- upvalues: CellLabel (val)
    -- types: a1: table
    local createElement_8, v1, v2
    local headers = a1.headers
    local cellWidths = a1.cellWidths
    local rows = a1.rows
    local v3 = {}
    local v4 = 0

    for i, v in ipairs(cellWidths) do
        table.insert(v3, v4)

        v4 = v4 + v
    end

    v4 = {}
    v4.Layout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    local v5 = verticalLines(v3, HeaderFrameHeight)

    for i2, i3 in ipairs(headers) do
        createElement_8 = Roact.createElement
        v2 = {
            text = i3,
            size = UDim2.new(cellWidths[i2], -CellPadding, 0, HeaderFrameHeight),
            pos = UDim2.new(v3[i2], CellPadding, 0, 0),
        }
        v5[i3] = (createElement_8(HeaderButton, v2))
    end

    v5.upperHorizontalLine = horizontalLine(0, 0)
    v5.lowerHorizontalLine = horizontalLine(1, -LineWidth)
    v4.Header = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, HeaderFrameHeight),
            BackgroundColor3 = InputDebugConstants.TableHeaderColor,
        },
        v5
    )

    if #rows ~= 0 then
        local AltRowColor, createElement_6, v6, v7, v8, v9
        v1 = a1

        for i4, j in ipairs(rows) do
            v6 = verticalLines(v3)

            for i5, k in ipairs(j) do
                v9 = string.format("Cell_%d", i5)
                v6[v9] = (Roact.createElement(
                    CellLabel,
                    {
                        text = k,
                        size = UDim2.new(cellWidths[i5], -CellPadding, 0, EntryFrameHeight),
                        pos = UDim2.new(v3[i5], CellPadding, 0, 0),
                        automaticSize = Enum.AutomaticSize.Y,
                    }
                ))
            end

            v6.lowerHorizontalLine = horizontalLine(1, -LineWidth)
            v7 = string.format("Row_%d", i4)
            createElement_6 = Roact.createElement
            v8 = {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            }
            AltRowColor = if i4 % 2 ~= 0 then
                InputDebugConstants.RowColor
            else
                InputDebugConstants.AltRowColor
            v8.BackgroundColor3 = AltRowColor
            v8.LayoutOrder = i4 + 1
            v4[v7] = (createElement_6("Frame", v8, v6))
        end
    else
        v4.Empty = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, EntryFrameHeight),
                BackgroundColor3 = InputDebugConstants.RowColor,
            },
            {
                Label = Roact.createElement(
                    CellLabel,
                    {
                        text = a1.emptyText or "None",
                        size = UDim2.new(1, -CellPadding, 1, 0),
                        pos = UDim2.fromOffset(CellPadding, 0),
                    }
                ),
            }
        )
        v1 = a1
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = v1.layoutOrder,
        },
        v4
    )
end