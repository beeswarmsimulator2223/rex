-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.MenuActionRow
-- Decompile time: 4.27 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local PlayerListIcon = require(Parent_2.Common.PlayerListIcon)
local PlayerContextualMenuStore = require(Parent_2.Common.PlayerContextualMenuStore)
local Constants = require(Parent_2.Common.Constants)
local u32 = {affordance = StateLayerAffordance.Background}

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), SignalsReact (val), PlayerContextualMenuStore (val), React (val), PlayerListIcon (val)
    -- upvalues: View (val), Text (val), u32 (val), Constants (val)
    -- types: a1: table
    local v1 = useTokens()
    local item = a1.item
    local v2 = SignalsReact.useSignalState(PlayerContextualMenuStore.getPendingConfirmKey)
    local v3 = false

    if item.requiresConfirm == true then
        v3 = v2 == item.key
    end

    local confirmLabel = if not v3 then
        item.label
    else
        if item.confirmLabel == nil then item.label else item.confirmLabel
    local u25 = a1.isInteractable ~= false
    local v4 = {item, u25}
    local v5 = React.useCallback(
        function() -- Line: 35; upvalues: u25 (val), PlayerContextualMenuStore (upval), item (val)
            if not u25 then
                return
            end

            PlayerContextualMenuStore.activateMenuItem(item)
        end,
        v4
    )
    local v6 = if item.icon == nil then
        nil
    else
        React.createElement(
            PlayerListIcon,
            {
                layoutOrder = 1,
                testId = "menu-action-row-icon",
                icon = item.icon,
                size = v1.Size.Size_500,
            }
        )

    return React.createElement(
        View,
        {
            tag = "row align-x-left align-y-center gap-none size-full-1000 auto-y",
            testId = "menu-action-row",
            LayoutOrder = a1.layoutOrder,
            onActivated = if not u25 then nil else v5,
            ref = a1.rowRef,
            stateLayer = if not u25 then nil else u32,
            selection = Constants.SELECTABLE,
        },
        {
            Icon = if v6 == nil then
                nil
            else
                React.createElement(
                    View,
                    {
                        tag = "row align-x-center align-y-center size-1000-1000",
                        LayoutOrder = 1,
                        testId = "menu-action-row-icon-column",
                    },
                    {Icon = v6}
                ),
            Label = React.createElement(
                View,
                {tag = "fill auto-y", LayoutOrder = 2, testId = "menu-action-row-label-column"},
                {
                    Text = React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                            testId = "menu-action-row-label",
                            Text = confirmLabel,
                        }
                    ),
                }
            ),
        }
    )
end)