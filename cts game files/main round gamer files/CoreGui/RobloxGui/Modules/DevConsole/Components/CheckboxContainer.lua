-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.CheckboxContainer
-- Decompile time: 5.34 ms

local CorePackages = game:GetService("CorePackages")
local TextService = game:GetService("TextService")
local Roact = require(CorePackages.Packages.Roact)
local Components = script.Parent.Parent.Components
local LabeledCheckbox = require(Components.LabeledCheckbox)
local CheckboxDropdown = require(Components.CheckboxDropdown)
local Constants = require(script.Parent.Parent.Constants)
local CheckboxHeight = Constants.UtilityBarFormatting.CheckboxHeight
local u34 = Constants.UtilityBarFormatting.CheckboxInnerPadding * 2
local FilterUnfilled = Constants.Image.FilterUnfilled
local FilterFilled = Constants.Image.FilterFilled
local v1 = Roact.PureComponent:extend("CheckboxContainer")

function v1.init(a1)
    -- Line: 20
    -- upvalues: TextService (val), Constants (val), CheckboxHeight (val), u34 (val), Roact (val)
    local TextSize

    function a1.onCheckboxClicked(a1_2, a2) -- Line: 21; upvalues: a1 (val)
        a1.props.onCheckboxChanged(a1_2, a2)
    end

    function a1.onCheckboxExpanded(a1_2, a2) -- Line: 27; upvalues: a1 (val)
        if a2.UserInputType == Enum.UserInputType.MouseButton1
            or a2.UserInputType == Enum.UserInputType.Touch
                and a2.UserInputState == Enum.UserInputState.End then
            a1:setState({expanded = true})
        end
    end

    function a1.onCloseCheckbox(a1_2, a2) -- Line: 39; upvalues: a1 (val)
        if a2.UserInputType == Enum.UserInputType.MouseButton1
            or a2.UserInputType == Enum.UserInputType.Touch
                and a2.UserInputState == Enum.UserInputState.End then
            a1:setState({expanded = false})
        end
    end

    if not a1.props.orderedCheckboxState then
        warn("CheckboxContainer must be passed a list of Box Names or else it only creates an empty frame")
    end

    local v1 = {}
    local v2 = 0
    local v3 = 0

    for i, v in ipairs(a1.props.orderedCheckboxState) do
        TextSize = TextService:GetTextSize(v.name, Constants.DefaultFontSize.UtilBar, Constants.Font.UtilBar, (Vector2.new(0, 0)))
        v1[i] = TextSize.X
        v2 = v2 + TextSize.X + CheckboxHeight + u34
        v3 = v3 + 1
    end

    a1.ref = Roact.createRef()
    a1.state = {expanded = false, textWidths = v1, numCheckboxes = v3, minFullLength = v2}
end

function v1.render(a1)
    -- Line: 79
    -- upvalues: Roact (val), LabeledCheckbox (val), Constants (val), CheckboxHeight (val), FilterFilled (val)
    -- upvalues: FilterUnfilled (val), CheckboxDropdown (val)
    local v1 = {}
    local frameWidth = a1.props.frameWidth
    local frameHeight = a1.props.frameHeight
    local pos = a1.props.pos
    local layoutOrder = a1.props.layoutOrder
    local orderedCheckboxState = a1.props.orderedCheckboxState
    local minFullLength = a1.state.minFullLength
    local expanded = a1.state.expanded
    local numCheckboxes = a1.state.numCheckboxes
    local v2 = false
    local v3 = a1

    for i, v in ipairs(orderedCheckboxState) do
        v1[v.name] = (Roact.createElement(
            LabeledCheckbox,
            {
                name = v.name,
                font = Constants.Font.UtilBar,
                fontSize = Constants.DefaultFontSize.UtilBar,
                checkboxHeight = CheckboxHeight,
                frameHeight = frameHeight,
                layoutOrder = i,
                isSelected = v.state,
                selectedColor = Constants.Color.SelectedBlue,
                unselectedColor = Constants.Color.UnselectedGray,
                onCheckboxClicked = v3.onCheckboxClicked,
            }
        ))
        v2 = v2 or v.state
    end

    if not (frameWidth < minFullLength) then
        v1.CheckboxLayout = Roact.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                FillDirection = Enum.FillDirection.Horizontal,
            }
        )
        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(0, frameWidth, 0, frameHeight),
                Position = pos,
                LayoutOrder = layoutOrder,
            },
            v1
        )
    end

    v1.CheckboxLayout = Roact.createElement(
        "UIListLayout",
        {
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            FillDirection = Enum.FillDirection.Vertical,
        }
    )
    local v4 = v3.ref.current and expanded
    local v5 = nil

    if v4 then
        local AbsolutePosition = v3.ref.current.AbsolutePosition
        v5 = UDim2.new(0, AbsolutePosition.X, 0, AbsolutePosition.Y + frameHeight + 3)
    end

    local createElement_2 = Roact.createElement
    local v6 = {Size = UDim2.new(0, frameHeight, 0, frameHeight), LayoutOrder = layoutOrder}
    v6.Image = v4 and FilterFilled or FilterUnfilled
    v6.BackgroundTransparency = 1
    v6.BorderColor3 = Constants.Color.Text
    v6[Roact.Event.InputEnded] = v3.onCheckboxExpanded
    v6[Roact.Ref] = v3.ref

    return createElement_2(
        "ImageButton",
        v6,
        {
            DropDown = v4
                and Roact.createElement(
                    CheckboxDropdown,
                    {
                        absolutePosition = v5,
                        frameWidth = frameWidth,
                        elementHeight = frameHeight,
                        numElements = numCheckboxes,
                        onCloseCheckbox = v3.onCloseCheckbox,
                    },
                    v1
                ),
        }
    )
end

return v1