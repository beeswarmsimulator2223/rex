-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiSubscriptionCell
-- Decompile time: 1.69 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View

return React.memo(function(a1) -- Line: 49; upvalues: React (val), View (val), Foundation (val); types: a1: table
    local createElement = React.createElement
    local v1 = {
        tag = if not a1.tag then
            "col size-full-0 auto-y gap-medium padding-medium bg-surface-100 radius-medium"
        else
            a1.tag,
        LayoutOrder = a1.layoutOrder,
        Position = a1.position,
        ZIndex = a1.zIndex,
    }
    v1.Active = a1.onActivated ~= nil
    v1.onActivated = a1.onActivated
    v1.selection = {Selectable = false}
    v1.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    v1.testId = a1.testId
    local v2 = {
        ContentRowSlot = if not a1.contentRowComponent then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = if not a1.contentRowSlotTag then "size-full-0 auto-y" else a1.contentRowSlotTag,
                },
                a1.contentRowComponent
            ),
    }
    v2.ButtonSlot = if not a1.buttonComponent then
        nil
    else
        React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = if not a1.buttonSlotTag then "size-full-0 auto-y" else a1.buttonSlotTag,
            },
            a1.buttonComponent
        )

    return createElement(View, v1, v2)
end)