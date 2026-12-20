-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.Filters.CheckboxGroup
-- Decompile time: 19.91 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local View = (require(Parent.Foundation)).View
local RoactGamepad = require(Parent.RoactGamepad)
local Focusable = RoactGamepad.Focusable

require(Parent.Dash)

local CheckboxButtonItem = require(script.Parent.CheckboxButtonItem)

local function CheckboxGroup(a1)
    -- Line: 65
    -- upvalues: RoactGamepad (val), React (val), Focusable (val), CheckboxButtonItem (val), View (val)
    -- types: a1: table
    local createElement_3, hideDividers, useCallback_2, v1, v2, v3, v4, v5, v6
    local v7 = RoactGamepad.useRefCache()
    local v8, u8 = React.useBinding(0)
    local u11 = RoactGamepad.useRefCache()
    local useCallback = React.useCallback
    local v9 = {a1.items, u11, u8, a1.onHeightChanged}
    local u20 = useCallback(
        function() -- Line: 71; upvalues: a1 (val), u11 (val), u8 (val)
            local v1 = 0

            for i, j in a1.items do
                v1 = v1 + (u11[j.id].current or 0)
            end

            u8(v1)

            if a1.onHeightChanged then
                a1.onHeightChanged(v1)
            end
        end,
        v9
    )
    local v10 = {
        layout = React.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 1)}
        ),
    }
    local v11 = nil
    local v12 = nil

    for i, j in a1.items, v11, v12 do
        v1 = false

        if a1.selectedValue then
            v1 = table.find(a1.selectedValue, j.id) ~= nil
        end

        v2 = v7["defaultChild-" .. i]
        v3 = "checkboxItem" .. j.id
        createElement_3 = React.createElement
        v4 = Focusable[CheckboxButtonItem]
        v5 = {
            id = j.id,
            text = j.text,
            onActivated = a1.onActivated,
            isSelected = v1,
            isDisabled = j.isDisabled,
            layoutOrder = i,
            itemHeight = a1.itemHeight,
            customView = j.customView,
            expandedView = j.expandedView,
            expandedViewHeight = j.expandedViewHeight,
            useDefaultControlState = a1.useDefaultControlState,
        }
        hideDividers = a1.hideDividers or i == #a1.items
        v5.hideDivider = hideDividers
        v5.ref = v7[i]
        v5.defaultChildRef = v2
        v5.defaultChild = v2
        v5.restorePreviousChildFocus = v1
        v5.NextSelectionUp = if not (i > 1) then nil else v7[i - 1]
        v5.NextSelectionDown = if not (i < #a1.items) then nil else v7[i + 1]
        useCallback_2 = React.useCallback
        v6 = {j.id, u11, u20}
        v5.onHeightChanged = useCallback_2(
            function(a1) -- Line: 116; upvalues: u11 (val), j (val), u20 (val); types: a1: number
                u11[j.id].current = a1
                u20()
            end,
            v6
        )
        v10[v3] = (createElement_3(v4, v5))
    end

    local items_2 = a1.items and #a1.items > 0

    return React.createElement(
        items_2 and Focusable[View] or View,
        {
            BackgroundTransparency = 1,
            defaultChild = items_2 and v7[1] or nil,
            Size = v8:map(function(a1) -- Line: 127
                return UDim2.new(1, 0, 0, a1)
            end),
            LayoutOrder = a1.layoutOrder,
            NextSelectionLeft = a1.NextSelectionLeft,
            NextSelectionRight = a1.NextSelectionRight,
            NextSelectionDown = a1.NextSelectionDown,
            NextSelectionUp = a1.NextSelectionUp,
            restorePreviousChildFocus = items_2 or nil,
            ref = a1.frameRef,
        },
        v10
    )
end

return React.forwardRef(function(a1, a2) -- Line: 141; upvalues: React (val), CheckboxGroup (val), Cryo (val)
    return React.createElement(
        CheckboxGroup,
        Cryo.Dictionary.join(
            a1,
            {frameRef = a2}
        )
    )
end)