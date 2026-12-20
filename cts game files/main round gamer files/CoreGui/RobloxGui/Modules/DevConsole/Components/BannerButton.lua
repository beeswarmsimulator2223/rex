-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.BannerButton
-- Decompile time: 2.67 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Immutable = require(script.Parent.Parent.Immutable)
local Constants = require(script.Parent.Parent.Constants)
local LineWidth = Constants.GeneralFormatting.LineWidth
local LineColor = Constants.GeneralFormatting.LineColor
local ArrowWidth = Constants.GeneralFormatting.ArrowWidth
local RightArrow = Constants.Image.RightArrow
local DownArrow = Constants.Image.DownArrow
local v1 = Roact.Component:extend("BannerButton")

function v1.render(a1)
    -- Line: 14
    -- upvalues: Roact (val), DownArrow (val), RightArrow (val), ArrowWidth (val), LineWidth (val), LineColor (val)
    -- upvalues: Immutable (val)
    local v1 = a1.props[Roact.Children] or {}
    local size = a1.props.size
    local pos = a1.props.pos
    local isExpandable = a1.props.isExpandable
    local isExpanded = a1.props.isExpanded
    local layoutOrder = a1.props.layoutOrder
    local v2 = a1.props.inset or 0
    local hideLines = a1.props.hideLines
    local onButtonPress = a1.props.onButtonPress
    local onMouseEnter = a1.props.onMouseEnter
    local onMouseLeave = a1.props.onMouseLeave
    local onMouseMove = a1.props.onMouseMove
    local onMouse2Click = a1.props.onMouse2Click
    local v3 = {}
    local v4 = onButtonPress

    if v4 then
        local createElement = Roact.createElement
        local v5 = {BackgroundTransparency = 1, Visible = isExpandable}
        v5.Image = isExpanded and DownArrow or RightArrow
        v5.Size = UDim2.new(0, ArrowWidth, 0, ArrowWidth)
        v5.Position = UDim2.new(0, v2, 0.5, -ArrowWidth / 2)
        v4 = createElement("ImageLabel", v5)
    end

    v3.BannerButtonArrow = v4

    if not hideLines then
        v3.HorizontalLineTop = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, LineWidth),
                BackgroundColor3 = LineColor,
            }
        )
        v3.HorizontalLineBottom = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, LineWidth),
                Position = UDim2.new(0, 0, 1, -LineWidth),
                BackgroundColor3 = LineColor,
            }
        )
    end

    return Roact.createElement(
        "ImageButton",
        {
            Size = size,
            Position = pos,
            BackgroundTransparency = 1,
            LayoutOrder = layoutOrder,
            [Roact.Event.Activated] = onButtonPress,
            [Roact.Event.MouseEnter] = onMouseEnter,
            [Roact.Event.MouseLeave] = onMouseLeave,
            [Roact.Event.MouseMoved] = onMouseMove,
            [Roact.Event.MouseButton2Click] = onMouse2Click,
        },
        Immutable.JoinDictionaries(v3, v1)
    )
end

return v1