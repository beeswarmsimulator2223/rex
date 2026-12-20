-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.MicroProfiler.RecentlyCapturedDumpsView
-- Decompile time: 2.42 ms

local CorePackages = game:GetService("CorePackages")
local Constants = require(script.Parent.Parent.Parent.Constants)
local MicroProfilerPanel = require(script.Parent.MicroProfilerPanel)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local v1 = Roact.Component:extend("RecentlyCapturedDumpsView")

function v1.render(a1) -- Line: 11; upvalues: Roact (val), Constants (val), MicroProfilerPanel (val)
    if a1.props.RecentDumpPaths then end

    local v1 = {}

    for i, v in ipairs(a1.props.RecentDumpPaths) do
        table.insert(
            v1,
            {
                DumpPathLabel = Roact.createElement(
                    "TextBox",
                    {
                        TextSize = 14,
                        BackgroundTransparency = 1,
                        TextEditable = false,
                        ClearTextOnFocus = false,
                        ClipsDescendants = true,
                        Font = Constants.Font.Log,
                        Text = v,
                        TextColor3 = Constants.Color.Text,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.fromScale(1, 1),
                    },
                    {
                        UIPadding = Roact.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, Constants.MicroProfilerFormatting.RecentDumpPathPadding),
                                PaddingRight = UDim.new(0, Constants.MicroProfilerFormatting.RecentDumpPathPadding),
                            }
                        ),
                    }
                ),
            }
        )
    end

    if #v1 == 0 then
        table.insert(
            v1,
            {
                NoDumpsLabel = Roact.createElement(
                    "TextLabel",
                    {
                        Text = "No recently captured MicroProfiler dumps.",
                        BackgroundTransparency = 1,
                        Font = Constants.Font.MainWindow,
                        TextColor3 = Constants.Color.Text,
                        TextSize = Constants.MicroProfilerFormatting.OptionTextSize,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Size = UDim2.fromScale(1, 1),
                    },
                    {
                        UIPadding = Roact.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, Constants.MicroProfilerFormatting.OptionTextPadding),
                            }
                        ),
                    }
                ),
            }
        )
    end

    return Roact.createElement(
        MicroProfilerPanel,
        {
            Title = "Recently captured MicroProfiler dumps",
            LayoutOrder = a1.props.LayoutOrder,
            Sections = {{Name = "RecentlyCapturedDumps", Rows = v1}},
        }
    )
end

return RoactRodux.connect(
    function(a1, a2) -- Line: 67
        return {RecentDumpPaths = a1.MicroProfiler.recentDumpPaths}
    end,
    nil
)(v1)