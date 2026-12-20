-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Cell.Small.SelectionGroup.SmallRadioButtonGroup
-- Decompile time: 3.30 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local Cryo = require(Parent_3.Cryo)
local RoactGamepad = require(Parent_3.RoactGamepad)
local t = require(Parent_3.t)
local CursorType = require(Parent.SelectionCursor.CursorType)
local useCursorByType = require(Parent.SelectionCursor.useCursorByType)
local SmallRadioButtonCell = require(Parent_2.App.Cell.Small.SelectionGroup.SmallRadioButtonCell)
local u38 = Roact.PureComponent:extend("SmallRadioButtonGroup")
u38.validateProps = t.strictInterface({
    items = t.optional(
        t.array(
            t.tuple(
                (t.strictInterface({
                    text = t.string,
                    id = t.string,
                    isDisabled = t.optional(t.boolean),
                }))
            )
        )
    ),
    selectedValue = t.optional(t.string),
    cursor = t.optional(t.table),
    onActivated = t.callback,
    layoutOrder = t.optional(t.number),
    useDefaultControlState = t.optional(t.boolean),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    frameRef = t.optional(t.table),
    isRoactGamepadEnabled = t.optional(t.boolean),
})
u38.defaultProps = {isRoactGamepadEnabled = true}

function u38.init(a1) -- Line: 65; upvalues: RoactGamepad (val)
    a1.gamepadRefs = a1.props.isRoactGamepadEnabled and RoactGamepad.createRefCache() or {}
end

function u38:renderButtonCell(a2, a3, a4)
    -- Line: 69
    -- upvalues: Roact (val), RoactGamepad (val), SmallRadioButtonCell (val)
    local createElement = Roact.createElement
    local v1 = if not a4 then SmallRadioButtonCell else RoactGamepad.Focusable[SmallRadioButtonCell]
    local v2 = {id = a2.id, text = a2.text, onActivated = self.props.onActivated}
    v2.isSelected = self.props.selectedValue == a2.id
    v2.isDisabled = a2.isDisabled
    v2.layoutOrder = a3
    v2.useDefaultControlState = self.props.useDefaultControlState
    v2[Roact.Ref] = self.gamepadRefs[a3]
    v2.NextSelectionUp = a3 > 1 and self.gamepadRefs[a3 - 1] or nil
    v2.NextSelectionDown = a3 < #self.props.items and self.gamepadRefs[a3 + 1] or nil
    v2.SelectionImageObject = self.props.cursor

    return createElement(v1, v2)
end

function u38.render(a1) -- Line: 89; upvalues: Roact (val), RoactGamepad (val)
    local gamepadRefs, v1, v2
    assert((a1.validateProps(a1.props)))

    local v3 = {
        layout = Roact.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 1)}
        ),
    }
    local isRoactGamepadEnabled = a1.props.isRoactGamepadEnabled
    local v4 = a1

    for i, v in ipairs(a1.props.items) do
        if not isRoactGamepadEnabled then
            gamepadRefs = v4.gamepadRefs
            v2 = v4.gamepadRefs[i] or Roact.createRef()
            gamepadRefs[i] = v2
        end

        v1 = "smallRadioButtonCell" .. v.id
        v3[v1] = (v4:renderButtonCell(v, i, isRoactGamepadEnabled))
    end

    local items = isRoactGamepadEnabled and v4.props.items and #v4.props.items > 0
    local createElement_2 = Roact.createElement
    local Frame = if not items then "Frame" else RoactGamepad.Focusable.Frame
    local v5 = {
        defaultChild = if not items then nil else v4.gamepadRefs[1],
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        LayoutOrder = v4.props.layoutOrder,
        NextSelectionLeft = v4.props.NextSelectionLeft,
        NextSelectionRight = v4.props.NextSelectionRight,
        NextSelectionDown = v4.props.NextSelectionDown,
        NextSelectionUp = v4.props.NextSelectionUp,
    }
    v5[Roact.Ref] = v4.props.frameRef

    return createElement_2(Frame, v5, v3)
end

return Roact.forwardRef(function(a1, a2)
    -- Line: 121
    -- upvalues: useCursorByType (val), CursorType (val), Roact (val), u38 (val), Cryo (val)
    return Roact.createElement(
        u38,
        Cryo.Dictionary.join(
            a1,
            {frameRef = a2, cursor = useCursorByType(CursorType.SelectionCell)}
        )
    )
end)