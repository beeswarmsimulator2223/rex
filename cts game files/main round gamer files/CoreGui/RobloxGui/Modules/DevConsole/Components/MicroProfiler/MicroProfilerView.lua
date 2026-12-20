-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.MicroProfiler.MicroProfilerView
-- Decompile time: 2.03 ms

local CorePackages = game:GetService("CorePackages")
local Immutable = require(script.Parent.Parent.Parent.Immutable)
local Roact = require(CorePackages.Packages.Roact)
local LocalActionsView = require(script.Parent.LocalActionsView)
local RecentlyCapturedDumpsView = require(script.Parent.RecentlyCapturedDumpsView)
local RecordAndDumpView = require(script.Parent.RecordAndDumpView)
local u35 = Roact.Component:extend("Column")
local v1 = Roact.Component:extend("MicroProfilerView")

function u35.render(a1) -- Line: 13; upvalues: Roact (val), Immutable (val)
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 0, 1, 0),
            LayoutOrder = a1.props.LayoutOrder,
        },
        Immutable.JoinDictionaries(
            {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        Padding = UDim.new(0, 12),
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                    }
                ),
            },
            a1.props[Roact.Children]
        )
    )
end

function v1.render(a1)
    -- Line: 35
    -- upvalues: Roact (val), u35 (val), LocalActionsView (val), RecordAndDumpView (val)
    -- upvalues: RecentlyCapturedDumpsView (val)
    return Roact.createElement(
        "Frame",
        {
            Size = a1.props.Size,
            BackgroundTransparency = a1.props.BackgroundTransparency,
            LayoutOrder = a1.props.LayoutOrder,
        },
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    Padding = UDim.new(0, 8),
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    VerticalFlex = Enum.UIFlexAlignment.Fill,
                }
            ),
            UIPadding = Roact.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, 0),
                    PaddingBottom = UDim.new(0, 0),
                    PaddingLeft = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 8),
                }
            ),
            LeftColumn = Roact.createElement(
                u35,
                {LayoutOrder = 1},
                {
                    LocalActionsView = Roact.createElement(
                        LocalActionsView,
                        {LayoutOrder = 1}
                    ),
                    RecordAndDumpView = Roact.createElement(
                        RecordAndDumpView,
                        {LayoutOrder = 2}
                    ),
                }
            ),
            RightColumn = Roact.createElement(
                u35,
                {LayoutOrder = 2},
                {RecentlyCapturedDumpsView = Roact.createElement(RecentlyCapturedDumpsView)}
            ),
        }
    )
end

return v1