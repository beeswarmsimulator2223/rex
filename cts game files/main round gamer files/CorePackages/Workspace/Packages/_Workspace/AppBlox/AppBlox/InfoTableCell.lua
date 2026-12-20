-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.InfoTableCell
-- Decompile time: 4.69 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Divider = Foundation.Divider
local Icon = Foundation.Icon
local Enums = Foundation.Enums

local function u16() -- Line: 11
end

local u17 = {affordance = Enums.StateLayerAffordance.None}

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: React (val), View (val), u16 (val), u17 (val), Divider (val), Icon (val), Enums (val)
    -- types: a1: table
    local v1 = (a1.numColumns or 1) == 1
    local u8 = a1.selectable ~= false
    local useMemo = React.useMemo
    local v2 = {u8, a1.selectionOrder}
    local v3 = useMemo(
        function() -- Line: 39; upvalues: u8 (val), a1 (val)
            if not u8 then
                return nil
            end

            return {Selectable = true, SelectionOrder = a1.selectionOrder}
        end,
        v2
    )
    local createElement = React.createElement
    local v4 = {tag = "col size-full-0 auto-y"}
    local onActivated = a1.onActivated or (if not u8 then nil else u16)
    v4.onActivated = onActivated
    v4.selection = v3
    v4.stateLayer = if not u8 then nil else if a1.onActivated then nil else u17
    v4.testId = a1.testId
    local v5 = {
        TopDivider = if v1 then nil else React.createElement(
            Divider,
            {LayoutOrder = 1}
        ),
    }
    v5.LabelValueContainer = React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = {
                ["row size-full-0 auto-y flex-x-between gap-medium padding-y-large"] = v1,
                ["col size-full-0 auto-y padding-y-medium"] = not v1,
            },
        },
        {
            Label = a1.labelComponent,
            ValueContainer = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = {
                        ["row size-0-full auto-xy fill align-x-right"] = v1,
                        ["row size-full-0 auto-y"] = not v1,
                    },
                },
                {
                    Value = a1.valueComponent,
                    ChevronIcon = if not a1.onActivated then
                        nil
                    else
                        React.createElement(
                            Icon,
                            {name = Enums.IconName.ChevronSmallRight}
                        ),
                }
            ),
        }
    )
    v5.BottomDivider = if a1.isLastInSingleColumn or not v1 then
        nil
    else
        React.createElement(
            Divider,
            {LayoutOrder = 3}
        )

    return createElement(View, v4, v5)
end)