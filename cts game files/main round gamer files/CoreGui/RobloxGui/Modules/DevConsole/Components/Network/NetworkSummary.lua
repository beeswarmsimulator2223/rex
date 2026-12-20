-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Network.NetworkSummary
-- Decompile time: 8.85 ms

local Scale, new_4, v1
local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Parent.Constants)
local SummaryHeaderNames = Constants.NetworkFormatting.SummaryHeaderNames
local SummaryCellWidths = Constants.NetworkFormatting.SummaryCellWidths
local HeaderFrameHeight = Constants.NetworkFormatting.HeaderFrameHeight
local EntryFrameHeight = Constants.NetworkFormatting.EntryFrameHeight
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local CellPadding = Constants.NetworkFormatting.CellPadding
local Text = Constants.Color.Text
local CellLabel = require(script.Parent.Parent.Parent.Components.CellLabel)
local HeaderButton = require(script.Parent.Parent.Parent.Components.HeaderButton)
local v2 = 0

for k, v in pairs(SummaryCellWidths) do
    v2 = v2 + v
end

local v3 = -v2
local u63 = {}
local u64 = {}
local v4 = {}

table.insert(u63, (UDim2.new(0, CellPadding, 0, 0)))
table.insert(u64, (UDim2.new(1, -v2 - CellPadding, 0, HeaderFrameHeight)))
table.insert(v4, (UDim2.new(1, -v2 - CellPadding, 0, EntryFrameHeight)))

for i, i2 in ipairs(SummaryCellWidths) do
    table.insert(u63, (UDim2.new(1, v3 + CellPadding, 0, 0)))
    table.insert(u64, (UDim2.new(0, i2 - CellPadding, 0, HeaderFrameHeight)))
    table.insert(v4, (UDim2.new(0, i2 - CellPadding, 0, EntryFrameHeight)))

    v3 = v3 + i2
end

local u111 = {}

for i3, j in ipairs(u63) do
    new_4 = UDim2.new
    Scale = j.X.Scale
    v1 = j.X.Offset - CellPadding
    u111[i3] = (new_4(Scale, v1, j.Y.Scale, j.Y.Offset))
end

local v5 = Roact.Component:extend("NetworkSummary")

function v5.render(a1)
    -- Line: 50
    -- upvalues: Roact (val), LineWidth (val), LineColor (val), u111 (val), HeaderFrameHeight (val)
    -- upvalues: SummaryHeaderNames (val), HeaderButton (val), u64 (val), u63 (val), CellLabel (val)
    -- upvalues: EntryFrameHeight (val), Text (val)
    local createElement_17, v1, v2, v3, v4
    local width = a1.props.width
    local httpSummaryTable = a1.props.httpSummaryTable or {}
    local layoutOrder = a1.props.layoutOrder
    local v5 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local v6 = {
        UpperHorizontalLine = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, LineWidth),
                BackgroundColor3 = LineColor,
            }
        ),
    }
    v6.LowerHorizontalLine = Roact.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, LineWidth),
            Position = UDim2.new(0, 0, 1, 0),
            BackgroundColor3 = LineColor,
        }
    )
    local v7 = #u111

    for i = 2, v7 do
        v4 = string.format("VerticalLine_%d", i)
        v6[v4] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(0, LineWidth, 0, HeaderFrameHeight),
                Position = u111[i],
                BackgroundColor3 = LineColor,
            }
        ))
    end

    for i2, v in ipairs(SummaryHeaderNames) do
        createElement_17 = Roact.createElement
        v2 = {text = v, size = u64[i2], pos = u63[i2]}
        v6[v] = (createElement_17(HeaderButton, v2))
    end

    v5.Header = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(0, width, 0, HeaderFrameHeight),
        },
        v6
    )
    v7 = 0

    for k, j in pairs(httpSummaryTable) do
        v7 = v7 + 1
        v1 = {
            RequestType = Roact.createElement(
                CellLabel,
                {text = j.RequestType, size = u64[1], pos = u63[1]}
            ),
        }
        v1.RequestCount = Roact.createElement(
            CellLabel,
            {text = j.RequestCount, size = u64[2], pos = u63[2]}
        )
        v1.FailedCount = Roact.createElement(
            CellLabel,
            {text = j.FailedCount, size = u64[3], pos = u63[3]}
        )
        v1.AverageTime = Roact.createElement(
            CellLabel,
            {
                text = string.format("%.3f", j.AverageTime),
                size = u64[4],
                pos = u63[4],
            }
        )
        v1.MinTime = Roact.createElement(
            CellLabel,
            {
                text = string.format("%.3f", j.MinTime),
                size = u64[5],
                pos = u63[5],
            }
        )
        v1.MaxTime = Roact.createElement(
            CellLabel,
            {
                text = string.format("%.3f", j.MaxTime),
                size = u64[6],
                pos = u63[6],
            }
        )
        v1.LowerHorizontalLine = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, LineWidth),
                Position = UDim2.new(0, 0, 1, 0),
                BackgroundColor3 = LineColor,
            }
        )
        v2 = #u111

        for k2 = 2, v2 do
            v3 = string.format("VerticalLine_%d", k2)
            v1[v3] = (Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, LineWidth, 1, 0),
                    Position = u111[k2],
                    BackgroundColor3 = LineColor,
                }
            ))
        end

        v5[j.RequestType] = (Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(0, width, 0, EntryFrameHeight),
                LayoutOrder = v7 + 1,
            },
            v1
        ))
    end

    if v7 == 0 then
        v5.Padding = Roact.createElement(
            "TextLabel",
            {
                Text = "No Summary Data Found",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(0, width, 0, EntryFrameHeight),
                TextColor3 = Text,
            }
        )
        v7 = 1
    end

    return Roact.createElement(
        "ScrollingFrame",
        {
            ScrollingEnabled = false,
            ScrollBarThickness = 0,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v7 * EntryFrameHeight + HeaderFrameHeight),
            LayoutOrder = layoutOrder,
        },
        v5
    )
end

return v5