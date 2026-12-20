-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Control.InteractableListItem
-- Decompile time: 2.28 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local Cryo = require(Parent_2.Cryo)
local Interactable = require(Parent.Core.Control.Interactable)
local SelectionMode = require(script.Parent.Enum.SelectionMode)
local v1 = Roact.PureComponent:extend("InteractableListItem")

function v1.init(a1) -- Line: 20; upvalues: SelectionMode (val), Cryo (val)
    function a1.onStateChanged(a1_2, a2) -- Line: 21; upvalues: a1 (val)
        a1.props.setInteractableState(a1.props.id, a2)
    end

    function a1.onActivated() -- Line: 24; upvalues: a1 (val), SelectionMode (upval), Cryo (upval)
        local selection = a1.props.selection
        local v1 = {a1.props.id}

        if a1.props.selectionMode == SelectionMode.Multiple then
            v1 = Cryo.List.filter(
                selection,
                function(a1_2) -- Line: 28; upvalues: a1 (upval)
                    return a1_2 ~= a1.props.id
                end
            )

            if #v1 == #selection then
                table.insert(v1, a1.props.id)
            end
        end

        if a1.props.onSelectionChanged then
            a1.props.onSelectionChanged(v1, selection)
        end

        if a1.props.selectionMode ~= SelectionMode.None then
            a1.props.setSelection(v1)
        end
    end
end

function v1.render(a1) -- Line: 44; upvalues: Cryo (val), Roact (val), Interactable (val)
    local v1, v2 = a1.props.renderItem(a1.props.item, a1.props.interactableState, Cryo.List.find(a1.props.selection, a1.props.id) ~= nil, a1.props.id)
    local createElement = Roact.createElement
    local join = Cryo.Dictionary.join
    local v3 = {BackgroundTransparency = 1, BorderSizePixel = 0, Size = a1.props.itemSize}
    local v4 = {onStateChanged = a1.onStateChanged}
    v4[Roact.Event.Activated] = a1.onActivated

    return createElement(
        Interactable,
        join(
            v3,
            v2 or {},
            v4
        ),
        v1
    )
end

return v1