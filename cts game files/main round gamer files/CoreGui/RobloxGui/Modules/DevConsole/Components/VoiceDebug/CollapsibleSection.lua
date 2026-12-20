-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.CollapsibleSection
-- Decompile time: 2.87 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Parent.Components
local CellLabel = require(Components.CellLabel)
local BannerButton = require(Components.BannerButton)
local Constants = require(script.Parent.Parent.Parent.Constants)
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local BorderGray = Constants.Color.BorderGray
local v1 = Roact.PureComponent:extend("CollapsibleSection")

function v1.init(a1) -- Line: 18
    a1.state = {
        expanded = if a1.props.defaultExpanded ~= nil then a1.props.defaultExpanded else true,
    }

    function a1.onButtonPress() -- Line: 23; upvalues: a1 (val)
        a1:setState(function(a1) -- Line: 24
            return {expanded = not a1.expanded}
        end)
    end
end

function v1.render(a1)
    -- Line: 30
    -- upvalues: Roact (val), MainRowPadding (val), BannerButton (val), CellLabel (val), Constants (val)
    -- upvalues: BorderGray (val)
    local v1
    local title = a1.props.title
    local headerNote = a1.props.headerNote
    local layoutOrder = a1.props.layoutOrder
    local expanded = a1.state.expanded
    local hideLines = a1.props.hideLines
    local createElement = Roact.createElement
    local v2 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = layoutOrder,
    }
    local v3 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, MainRowPadding),
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v4 = {
        isExpandable = true,
        layoutOrder = 1,
        size = UDim2.new(1, 0, 0, 20),
        isExpanded = expanded,
        hideLines = hideLines,
        onButtonPress = a1.onButtonPress,
    }
    local v5 = {
        Label = Roact.createElement(
            CellLabel,
            {
                bold = true,
                text = title,
                size = UDim2.new(1, -20, 1, 0),
                pos = UDim2.new(0, 20, 0, 0),
            }
        ),
    }
    local v6 = headerNote
        and Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Text = headerNote,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -8, 0.5, 0),
                Size = UDim2.new(0, 0, 1, 0),
                AutomaticSize = Enum.AutomaticSize.X,
                Font = Constants.Font.MainWindow,
                TextSize = Constants.DefaultFontSize.MainWindow - 2,
                TextColor3 = BorderGray,
                TextXAlignment = Enum.TextXAlignment.Right,
            }
        )
        or nil
    v5.Note = v6
    v3.Header = createElement_3(BannerButton, v4, v5)

    if not expanded then
        v1 = nil
    else
        local createElement_6 = Roact.createElement
        v1 = createElement_6(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, MainRowPadding),
                    }
                ),
                Children = Roact.createFragment(
                    a1.props[Roact.Children] or {}
                ),
            }
        )
            or nil
    end

    v3.Content = v1

    return createElement("Frame", v2, v3)
end

return v1