-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Control.InteractableList
-- Decompile time: 5.02 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Cryo = require(Parent_2.Cryo)
local bindingValidator = require(Parent.Core.Utility.bindingValidator)
local ControlState = require(Parent.Core.Control.Enum.ControlState)
local InteractableListItem = require(script.Parent.InteractableListItem)
local SelectionMode = require(script.Parent.Enum.SelectionMode)
local v1 = Roact.PureComponent:extend("InteractableList")
v1.validateProps = t.strictInterface({
    itemList = t.table,
    renderItem = t.callback,
    renderList = t.optional(t.callback),
    selection = t.optional(t.table),
    selectionMode = t.optional(SelectionMode.isEnumValue),
    onSelectionChanged = t.optional(t.callback),
    size = t.optional(t.UDim2),
    position = t.optional(t.UDim2),
    layoutOrder = t.optional(t.integer),
    padding = t.optional(t.UDim),
    fillDirection = t.optional(t.enum(Enum.FillDirection)),
    horizontalAlignment = t.optional(t.enum(Enum.HorizontalAlignment)),
    verticalAlignment = t.optional(t.enum(Enum.VerticalAlignment)),
    sortOrder = t.optional(t.enum(Enum.SortOrder)),
    automaticSize = t.optional(t.enum(Enum.AutomaticSize)),
    itemSize = t.optional(t.union(t.UDim2, bindingValidator(t.UDim2))),
})
v1.defaultProps = {
    renderList = function(a1, a2, a3) -- Line: 60; upvalues: Roact (val)
        local v1 = {
            Roact.createElement(
                "UIListLayout",
                {
                    key = "$layout",
                    Padding = a3.padding,
                    FillDirection = a3.fillDirection,
                    HorizontalAlignment = a3.horizontalAlignment,
                    VerticalAlignment = a3.verticalAlignment,
                    SortOrder = a3.sortOrder,
                }
            ),
        }

        for k in pairs(a1) do
            table.insert(v1, (a2(k)))
        end

        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = a3.size,
                Position = a3.position,
                AutomaticSize = a3.automaticSize,
            },
            v1
        )
    end,
    size = UDim2.fromScale(1, 1),
    itemSize = UDim2.fromScale(1, 1),
    selectionMode = SelectionMode.Single,
}

function v1.init(a1) -- Line: 88; upvalues: SelectionMode (val), Cryo (val)
    local v1 = {interactable = {}, selection = {}}

    if a1.props.selectionMode == SelectionMode.Single then
        local v2 = next(a1.props.itemList)

        if v2 ~= nil then
            v1.selection = {v2}
        end
    end

    a1:setState(v1)

    function a1.setInteractableState(a1_2, a2) -- Line: 101; upvalues: a1 (val), Cryo (upval)
        a1:setState(function(a1) -- Line: 102; upvalues: Cryo (upval), a1_2 (val), a2 (val)
            return {
                interactable = Cryo.Dictionary.join(
                    a1.interactable,
                    {[a1_2] = a2}
                ),
            }
        end)
    end

    function a1.setSelection(a1_2) -- Line: 110; upvalues: a1 (val)
        a1:setState({selection = a1_2})
    end
end

function v1:getSelection() -- Line: 117; upvalues: SelectionMode (val), Cryo (val)
    if self.props.selection then
        return self.props.selection
    end

    if self.props.selectionMode == SelectionMode.None then
        return {}
    end

    local v1 = Cryo.List.filter(
        self.state.selection,
        function(a1) -- Line: 124; upvalues: self (val)
            return self.props.itemList[a1] ~= nil
        end
    )

    if self.props.selectionMode ~= SelectionMode.Single then
        return v1
    end

    local v2 = v1[#v1]

    if v2 == nil then
        v2 = next(self.props.itemList)
    end

    if v2 ~= nil then
        return {v2}
    end

    return {}
end

function v1.didMount(a1) -- Line: 142
    if a1.props.selection == nil and a1.props.onSelectionChanged then
        a1.props.onSelectionChanged(a1:getSelection())
    end
end

function v1.render(a1) -- Line: 148; upvalues: ControlState (val), Roact (val), InteractableListItem (val)
    return a1.props.renderList(
        a1.props.itemList,
        function(a1_2)
            -- Line: 149
            -- upvalues: a1 (val), ControlState (upval), Roact (upval), InteractableListItem (upval)
            local Default = a1.state.interactable[a1_2] or ControlState.Default
            local v1 = a1:getSelection()
            local createElement = Roact.createElement
            local v2 = InteractableListItem
            local v3 = {
                id = a1_2,
                item = a1.props.itemList[a1_2],
                interactableState = Default,
                selection = v1,
                renderItem = a1.props.renderItem,
            }
            local itemSize = a1.props.itemList[a1_2]
                and a1.props.itemList[a1_2].itemSize
                or a1.props.itemSize
            v3.itemSize = itemSize
            v3.selectionMode = a1.props.selectionMode
            v3.onSelectionChanged = a1.props.onSelectionChanged
            v3.setInteractableState = a1.setInteractableState
            v3.setSelection = a1.setSelection
            v3.key = tostring(a1_2)

            return createElement(v2, v3)
        end,
        a1.props
    )
end

return v1