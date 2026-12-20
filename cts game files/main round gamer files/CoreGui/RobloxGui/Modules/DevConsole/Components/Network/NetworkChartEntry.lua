-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Network.NetworkChartEntry
-- Decompile time: 3.90 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Parent.Constants)
local EntryFrameHeight = Constants.NetworkFormatting.EntryFrameHeight
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local ResponseStrHeight = Constants.NetworkFormatting.ResponseStrHeight
local ResponseWidthRatio = Constants.NetworkFormatting.ResponseWidthRatio
local u27 = (1 - ResponseWidthRatio) / 2
local u29 = (1 - ResponseWidthRatio) / 4
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local HeaderButton = require(Components.HeaderButton)
local BannerButton = require(Components.BannerButton)

return function(a1)
    -- Line: 21
    -- upvalues: Roact (val), CellLabel (val), LineColor (val), LineWidth (val), EntryFrameHeight (val)
    -- upvalues: BannerButton (val), u27 (val), HeaderButton (val), ResponseStrHeight (val), u29 (val)
    local v1
    local size = a1.size
    local entry = a1.entry
    local entryCellSize = a1.entryCellSize
    local cellOffset = a1.cellOffset
    local verticalOffsets = a1.verticalOffsets
    local layoutOrder = a1.layoutOrder
    local showResponse = a1.showResponse
    local responseBodyHeight = a1.responseBodyHeight
    local onButtonPress = a1.onButtonPress
    local v2 = {
        Num = Roact.createElement(
            CellLabel,
            {text = entry.Num, size = entryCellSize[1], pos = cellOffset[1]}
        ),
    }
    v2.Method = Roact.createElement(
        CellLabel,
        {text = entry.Method, size = entryCellSize[2], pos = cellOffset[2]}
    )
    v2.Status = Roact.createElement(
        CellLabel,
        {text = entry.Status, size = entryCellSize[3], pos = cellOffset[3]}
    )
    v2.Time = Roact.createElement(
        CellLabel,
        {
            text = string.format("%.3f", entry.Time),
            size = entryCellSize[4],
            pos = cellOffset[4],
        }
    )
    v2.RequestType = Roact.createElement(
        CellLabel,
        {text = entry.RequestType, size = entryCellSize[5], pos = cellOffset[5]}
    )
    v2.Url = Roact.createElement(
        CellLabel,
        {text = entry.Url, size = entryCellSize[6], pos = cellOffset[6]}
    )
    v2.LowerHorizontalLine = Roact.createElement(
        "Frame",
        {BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = LineColor}
    )
    local v3 = #verticalOffsets

    for i = 2, v3 do
        v1 = string.format("VerticalLine_%d", i)
        v2[v1] = (Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(0, LineWidth, 0, EntryFrameHeight),
                Position = verticalOffsets[i],
                BackgroundColor3 = LineColor,
            }
        ))
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = size, LayoutOrder = layoutOrder},
        {
            Button = Roact.createElement(
                BannerButton,
                {
                    size = UDim2.new(1, 0, 0, EntryFrameHeight),
                    pos = UDim2.new(),
                    isExpanded = showResponse,
                    onButtonPress = onButtonPress,
                },
                v2
            ),
            Response = showResponse
                and Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, responseBodyHeight),
                        Position = UDim2.new(u27, 0, 0, EntryFrameHeight),
                    },
                    {
                        Text = Roact.createElement(
                            HeaderButton,
                            {
                                text = "Response Body:",
                                size = UDim2.new(1, 0, 0, ResponseStrHeight),
                                pos = UDim2.new(-u29, 0, 0, 0),
                            }
                        ),
                        ResponseBody = Roact.createElement(
                            CellLabel,
                            {
                                text = entry.Response,
                                size = UDim2.new(0.8, 0, 1, -ResponseStrHeight),
                                pos = UDim2.new(0, 0, 0, ResponseStrHeight),
                            }
                        ),
                    }
                ),
        }
    )
end