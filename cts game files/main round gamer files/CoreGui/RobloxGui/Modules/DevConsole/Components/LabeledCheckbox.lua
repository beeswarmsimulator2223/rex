-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LabeledCheckbox
-- Decompile time: 2.67 ms

local CorePackages = game:GetService("CorePackages")
local TextService = game:GetService("TextService")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local Checkbox = require(script.Parent.Checkbox)
local CheckboxInnerPadding = Constants.UtilityBarFormatting.CheckboxInnerPadding
local v1 = Roact.Component:extend("LabeledCheckbox")

function v1.render(a1)
    -- Line: 11
    -- upvalues: TextService (val), Roact (val), CheckboxInnerPadding (val), Checkbox (val), Constants (val)
    local checkboxHeight = a1.props.checkboxHeight
    local frameHeight = a1.props.frameHeight
    local layoutOrder = a1.props.layoutOrder
    local name = a1.props.name
    local font = a1.props.font
    local fontSize = a1.props.fontSize

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, checkboxHeight + (TextService:GetTextSize(name, fontSize, font, (Vector2.new(0, frameHeight)))).X + CheckboxInnerPadding * 2, 0, frameHeight),
            LayoutOrder = layoutOrder,
        },
        {
            Checkbox = Roact.createElement(
                Checkbox,
                {
                    Name = name,
                    IsSelected = a1.props.isSelected,
                    SelectedColor = a1.props.selectedColor,
                    UnselectedColor = a1.props.unselectedColor,
                    Size = UDim2.new(0, checkboxHeight, 0, checkboxHeight),
                    Position = UDim2.new(0, 0, 0.5, -checkboxHeight / 2),
                    OnSelectedStateChanged = a1.props.onCheckboxClicked,
                }
            ),
            Text = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Text = name,
                    TextColor3 = Constants.Color.Text,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Font = font,
                    TextSize = fontSize,
                    Size = UDim2.new(1, -frameHeight, 1, 0),
                    Position = UDim2.new(0, checkboxHeight + CheckboxInnerPadding, 0, 0),
                }
            ),
        }
    )
end

return v1