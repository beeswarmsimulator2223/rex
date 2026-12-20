-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components._Checkbox
-- Decompile time: 2.44 ms

local CorePackages = game:GetService("CorePackages")
local TextService = game:GetService("TextService")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local CheckboxInnerPadding = Constants.UtilityBarFormatting.CheckboxInnerPadding
local v1 = Roact.Component:extend("Checkbox")

function v1.render(a1)
    -- Line: 10
    -- upvalues: Constants (val), TextService (val), Roact (val), CheckboxInnerPadding (val)
    local checkboxHeight = a1.props.checkboxHeight
    local frameHeight = a1.props.frameHeight
    local layoutOrder = a1.props.layoutOrder
    local name = a1.props.name
    local font = a1.props.font
    local fontSize = a1.props.fontSize
    local isSelected = a1.props.isSelected
    local selectedColor = a1.props.selectedColor
    local unselectedColor = a1.props.unselectedColor
    local onCheckboxClicked = a1.props.onCheckboxClicked
    local Check = ""
    local v1 = 1
    local v2 = unselectedColor

    if isSelected then
        Check = Constants.Image.Check
        v1 = 0
        v2 = selectedColor
    end

    local X = (TextService:GetTextSize(name, fontSize, font, (Vector2.new(0, frameHeight)))).X
    local createElement = Roact.createElement
    local v3 = {
        Size = UDim2.new(0, checkboxHeight + X + CheckboxInnerPadding * 2, 0, frameHeight),
        BackgroundTransparency = 1,
        LayoutOrder = layoutOrder,
    }

    v3[Roact.Event.Activated] = function(a1)
        -- Line: 43
        -- upvalues: onCheckboxClicked (val), name (val), isSelected (val)
        onCheckboxClicked(name, not isSelected)
    end

    return createElement(
        "ImageButton",
        v3,
        {
            Icon = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 0,
                    Image = Check,
                    Size = UDim2.new(0, checkboxHeight, 0, checkboxHeight),
                    Position = UDim2.new(0, 0, 0.5, -checkboxHeight / 2),
                    BackgroundColor3 = v2,
                    BorderColor3 = Constants.Color.Text,
                    BorderSizePixel = v1,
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