-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.MicroProfiler.MicroProfilerPanel
-- Decompile time: 8.23 ms

local CorePackages = game:GetService("CorePackages")
local BoxButton = require(script.Parent.Parent.BoxButton)
local Constants = require(script.Parent.Parent.Parent.Constants)
local Immutable = require(script.Parent.Parent.Parent.Immutable)
local Roact = require(CorePackages.Packages.Roact)
local v1 = Roact.Component:extend("MicroProfilerPanel")

function v1:createTabSelector(a2) -- Line: 10; upvalues: Roact (val), Constants (val), BoxButton (val)
    local v1
    local Size = a2.Size
    local Position = a2.Position or UDim2.new(0, 0, 0, 0)
    local ButtonSize = a2.ButtonSize
    local LayoutOrder = a2.LayoutOrder

    local function createHighlight(a1, a2)
        -- Line: 16
        -- upvalues: self (val), Roact (upval), Constants (upval)
        -- types: a1: string, a2: number
        if self.state.CurrentSection == a1 then
            return (Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    ZIndex = 10,
                    Size = UDim2.new(0, Constants.MicroProfilerFormatting.TabButtonWidth, 0, Constants.MicroProfilerFormatting.TabButtonPad),
                    Position = UDim2.new(0, Constants.MicroProfilerFormatting.TabButtonWidth * (a2 - 1), 0, Constants.MicroProfilerFormatting.TabsHeight - Constants.MicroProfilerFormatting.TabButtonPad),
                    BackgroundColor3 = Constants.Color.HighlightBlue,
                }
            ))
        end

        return nil
    end

    local v2 = {}

    for i, j in self.props.Sections do
        v1 = ("Button_%*"):format((string.format("%02d", i)))
        v2[v1] = (Roact.createElement(
            BoxButton,
            {
                text = j.Name,
                size = ButtonSize,
                pos = UDim2.new(0, (i - 1) * ButtonSize.X.Offset, 0, 0),
                onClicked = function() -- Line: 44; upvalues: self (val), j (val)
                    self:setState({CurrentSection = j.Name})
                end,
            }
        ))
        v1 = ("ButtonHighlight_%*"):format((string.format("%02d", i)))
        v2[v1] = (createHighlight(j.Name, i))
    end

    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = Size, Position = Position, LayoutOrder = LayoutOrder},
        v2
    )
end

function v1.init(a1) -- Line: 59
    assert(a1.props.Sections[1] ~= nil, "MicroProfilerPanel requires at least one section.")

    a1.state = {CurrentSection = a1.props.Sections[1].Name}
end

function v1.render(a1) -- Line: 67; upvalues: Roact (val), Constants (val), Immutable (val)
    local v1, v2
    assert(a1.props.Sections[1] ~= nil, "MicroProfilerPanel requires at least one section.")

    local Sections = a1.props.Sections
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in Sections, v4, v5 do
        v3[j.Name] = {}

        for k, n in j.Rows do
            v1 = v3[j.Name]
            v2 = ("Row_%*"):format((string.format("%02d", k)))
            v1[v2] = (Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, Constants.MicroProfilerFormatting.OptionRowHeight),
                    LayoutOrder = k * 2,
                },
                n
            ))

            if k < #j.Rows then
                v1 = v3[j.Name]
                v2 = ("HorizontalLine_%*"):format((string.format("%02d", k)))
                v1[v2] = (Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, 1),
                        BackgroundColor3 = Color3.new(1, 1, 1),
                        LayoutOrder = k * 2 + 1,
                    }
                ))
            end
        end
    end

    local createElement = Roact.createElement
    v5 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        LayoutOrder = v6.props.LayoutOrder,
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v7 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
            }
        ),
        Title = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, Constants.MicroProfilerFormatting.PanelTitleHeight),
                Text = v6.props.Title,
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = Constants.Font.MainWindowBold,
                TextSize = Constants.MicroProfilerFormatting.TextSizePanelTitle,
                TextColor3 = Color3.new(1, 1, 1),
            }
        ),
        Tabs = if not (#Sections > 1) then
            nil
        else
            v6:createTabSelector({
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, Constants.MicroProfilerFormatting.TabsHeight),
                Position = UDim2.new(0, 0, 0, 0),
                ButtonSize = UDim2.new(0, Constants.MicroProfilerFormatting.TabButtonWidth, 1, 0),
            }),
    }
    local v8 = ("Table_%*"):format(v6.state.CurrentSection)
    v7[v8] = (Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        Immutable.JoinDictionaries(
            {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                    }
                ),
                UIStroke = Roact.createElement(
                    "UIStroke",
                    {
                        Thickness = 1,
                        Color = Color3.new(1, 1, 1),
                        BorderStrokePosition = Enum.BorderStrokePosition.Inner,
                    }
                ),
            },
            v3[v6.state.CurrentSection]
        )
    ))

    return createElement("Frame", v5, v7)
end

return v1