-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.InputButton.RadioButtonList
-- Decompile time: 6.77 ms

local Parent = script.Parent.Parent.Parent.Parent
local UIBlox = Parent.UIBlox
local Roact = require(Parent.Roact)
local RoactGamepad = require(Parent.RoactGamepad)
local t = require(Parent.t)
local RadioButton = require(script.Parent.RadioButton)
local Cryo = require(Parent.Cryo)
local useCursorByType = require(UIBlox.App.SelectionCursor.useCursorByType)
local CursorType = require(UIBlox.App.SelectionCursor.CursorType)
local u37 = Roact.PureComponent:extend("RadioButtonList")
u37.validateProps = t.strictInterface({
    radioButtons = t.array(
        t.union(
            t.string,
            (t.strictInterface({label = t.string, isDisabled = t.optional(t.boolean)}))
        )
    ),
    onActivated = t.callback,
    elementSize = t.UDim2,
    initialValue = t.optional(t.number),
    currentValue = t.optional(t.number),
    layoutOrder = t.optional(t.number),
    padding = t.optional(t.UDim),
    automaticSize = t.optional(t.boolean),
    cursor = t.table,
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    forwardRef = t.optional(t.table),
    isRoactGamepadEnabled = t.optional(t.boolean),
})
u37.defaultProps = {isRoactGamepadEnabled = true}

function u37.init(a1) -- Line: 57; upvalues: RoactGamepad (val)
    local isDisabled
    a1.state = {currentValue = a1.props.initialValue or 0}
    local v1 = {}

    for i, v in ipairs(a1.props.radioButtons) do
        isDisabled = not (type(v) ~= "table") and v.isDisabled or false
        v1[i] = isDisabled
    end

    a1.state.disabledIndices = v1

    function a1.doLogic(a1_2) -- Line: 68; upvalues: a1 (val)
        if a1.state.disabledIndices[a1_2] then
            return
        end

        a1:setState({currentValue = a1_2})
        a1.props.onActivated(a1_2)
    end

    a1.gamepadRefs = a1.props.isRoactGamepadEnabled and RoactGamepad.createRefCache() or {}
end

function u37:renderWithProviders(a2, a3) -- Line: 81; upvalues: Roact (val), RoactGamepad (val), RadioButton (val)
    local createElement_3, gamepadRefs, v1, v2, v3, v4
    local v5 = {
        layout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = self.props.padding,
            }
        ),
    }

    for i, v in ipairs(self.props.radioButtons) do
        if not self.props.isRoactGamepadEnabled then
            gamepadRefs = self.gamepadRefs
            v1 = self.gamepadRefs[i] or Roact.createRef()
            gamepadRefs[i] = v1
        end

        v4 = "RadioButton" .. i
        createElement_3 = Roact.createElement
        v2 = if not self.props.isRoactGamepadEnabled then
            RadioButton
        else
            RoactGamepad.Focusable[RadioButton]
        v3 = {text = not (type(v) ~= "table") and v.label or v}
        v3.isSelected = if self.props.currentValue == nil then
            i == self.state.currentValue
        else
            i == self.props.currentValue
        v3.isDisabled = self.state.disabledIndices[i]
        v3.onActivated = self.doLogic
        v3.size = self.props.elementSize
        v3.layoutOrder = i
        v3.id = i
        v3.isRoactGamepadEnabled = self.props.isRoactGamepadEnabled
        v3[Roact.Ref] = self.gamepadRefs[i]
        v3.NextSelectionUp = i > 1 and self.gamepadRefs[i - 1] or nil
        v3.NextSelectionDown = i < #self.props.radioButtons and self.gamepadRefs[i + 1]
            or nil
        v3.SelectionImageObject = a3
        v3.inputBindings = if not self.props.isRoactGamepadEnabled then
            nil
        else
            {
                OnActivatedButton = RoactGamepad.Input.onBegin(
                    Enum.KeyCode.ButtonA,
                    function() -- Line: 112; upvalues: self (val), i (val)
                        self.doLogic(i)
                    end
                ),
            }
        v5[v4] = (createElement_3(v2, v3))
    end

    local createElement_2 = Roact.createElement
    local Frame = if not self.props.isRoactGamepadEnabled then
        "Frame"
    else
        RoactGamepad.Focusable.Frame
    local v6 = {}
    local v7 = if not self.props.automaticSize then
        UDim2.fromScale(1, 1)
    else
        UDim2.fromScale(1, 0)
    v6.Size = v7
    v6.AutomaticSize = if not self.props.automaticSize then nil else Enum.AutomaticSize.Y
    v6.BackgroundTransparency = 1
    v6.LayoutOrder = self.props.layoutOrder
    v6[Roact.Ref] = self.props.forwardRef
    v6.NextSelectionLeft = self.props.NextSelectionLeft
    v6.NextSelectionRight = self.props.NextSelectionRight
    v6.NextSelectionDown = self.props.NextSelectionDown
    v6.NextSelectionUp = self.props.NextSelectionUp

    return createElement_2(Frame, v6, v5)
end

function u37.render(a1) -- Line: 134
    return a1:renderWithProviders(nil, a1.props.cursor)
end

return Roact.forwardRef(function(a1, a2)
    -- Line: 138
    -- upvalues: useCursorByType (val), CursorType (val), Roact (val), u37 (val), Cryo (val)
    return Roact.createElement(
        u37,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2, cursor = useCursorByType(CursorType.RoundedRect)}
        )
    )
end)