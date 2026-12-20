-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Traversal.HistoryMenu
-- Decompile time: 10.23 ms

local Parent = script:FindFirstAncestor("CoreScriptsRoactCommon").Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Constants = require(script.Parent.Constants)
local TraversalTelemetry = require(script.Parent.TraversalTelemetry)
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local Menu = Foundation.Menu
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local View = Foundation.View
local useLocalization = Localization.Hooks.useLocalization

local function formatTags(a1) -- Line: 39
    if typeof(a1) == "table" then
        return a1
    end

    return {[a1] = true}
end

local function setMenuSelection(a1, a2, a3) -- Line: 46; upvalues: PopoverSide (val); types: a2: userdata
    if a1 and a1.current then
        if a3 == PopoverSide.Top then
            a1.current.NextSelectionUp = a2
            return
        end

        if a3 == PopoverSide.Bottom then
            a1.current.NextSelectionDown = a2
        end
    end
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 61
        -- upvalues: Constants (val), React (val), useLocalization (val), PopoverSide (val), Cryo (val)
        -- upvalues: TraversalTelemetry (val), IconName (val), View (val), Icon (val), Menu (val), PopoverAlign (val)
        -- types: a1: table
        local idleButtonStateIsDown = if a1.idleButtonStateIsDown == nil then
            Constants.DEFAULT_CHEVRON_BUTTON_STATE
        else
            a1.idleButtonStateIsDown
        local u10, u11 = React.useState(false)
        local u20 = useLocalization({history = "CoreScripts.TopBar.Traversal.History"})
        local u24 = React.useRef(nil)
        local useCallback = React.useCallback
        local v1 = {a1.menuSide}
        local v2 = useCallback(
            function(a1_2) -- Line: 76; upvalues: u24 (val), a1 (val), PopoverSide (upval); types: a1_2: userdata
                local menuSide = a1.menuSide

                if u24 then
                    if not u24.current then
                        return
                    end

                    if menuSide == PopoverSide.Top then
                        u24.current.NextSelectionUp = a1_2
                        return
                    end

                    if menuSide == PopoverSide.Bottom then
                        u24.current.NextSelectionDown = a1_2
                    end
                end
            end,
            v1
        )
        local useMemo = React.useMemo
        local v3 = {a1.historyButtonTags}
        local v4 = useMemo(
            function() -- Line: 80; upvalues: a1 (val), Cryo (upval)
                local v1

                if not a1.historyButtonTags then
                    v1 = {}
                else
                    local historyButtonTags = a1.historyButtonTags
                    v1 = if typeof(historyButtonTags) ~= "table" then
                        {[historyButtonTags] = true}
                    else
                        historyButtonTags
                end

                return Cryo.Dictionary.join(
                    {["row auto-xy align-y-center align-x-center radius-medium"] = true},
                    v1
                )
            end,
            v3
        )
        local useCallback_2 = React.useCallback
        local v5 = {u10, a1.onMenuToggled}
        local u49 = useCallback_2(
            function() -- Line: 87; upvalues: a1 (val), u10 (val), u11 (val)
                if a1.onMenuToggled then
                    a1.onMenuToggled(not u10)
                end

                u11(not u10)
            end,
            v5
        )
        local u54 = React.useCallback(
            function() -- Line: 95; upvalues: u11 (val), a1 (val)
                u11(false)

                if a1.onMenuToggled then
                    a1.onMenuToggled(false)
                end
            end,
            {}
        )
        local useEffect = React.useEffect
        local v6 = {a1.closeMenuConn, u54}

        useEffect(
            function() -- Line: 101; upvalues: a1 (val), u54 (val)
                if not a1.closeMenuConn then
                    return
                end

                local u5 = a1.closeMenuConn(u54)

                return function() -- Line: 107; upvalues: u5 (val)
                    for i, j in u5 do
                        j:Disconnect()
                    end
                end
            end,
            v6
        )

        local useCallback_4 = React.useCallback
        v6 = {u54, a1.onMenuItemSelected}
        v5 = useCallback_4(
            function(a1_2)
                -- Line: 114
                -- upvalues: TraversalTelemetry (upval), u54 (val), a1 (val)
                -- types: a1_2: number
                TraversalTelemetry.sendHistoryMenuItemClick({
                    integration_id = "history_dropdown",
                    event_type = "click",
                    destination_universe_id = tostring(a1_2),
                })

                u54()

                if not a1.onMenuItemSelected then
                    return
                end

                a1.onMenuItemSelected(a1_2)
            end,
            v6
        )
        local useCallback_5 = React.useCallback
        local v7 = {u54, a1.onHistorySelected}
        local u75 = useCallback_5(
            function() -- Line: 128; upvalues: TraversalTelemetry (upval), u54 (val), a1 (val)
                TraversalTelemetry.sendHistoryMenuHistoryClick({integration_id = "history_landing", event_type = "click"})
                u54()
                a1.onHistorySelected()
            end,
            v7
        )
        local useMemo_2 = React.useMemo
        local v8 = {a1.historyItems}
        v6 = useMemo_2(
            function() -- Line: 138; upvalues: Cryo (upval), a1 (val), u20 (val), IconName (upval), u75 (val)
                return (Cryo.List.join(
                    Cryo.List.map(
                        a1.historyItems,
                        function(a1) -- Line: 139
                            return {id = a1.universeId, text = a1.text, icon = a1.icon}
                        end
                    ),
                    {
                        {
                            id = "history",
                            text = u20.history,
                            icon = IconName.ClockSpinReverse,
                            onActivated = u75,
                        },
                    }
                ))
            end,
            v8
        )
        local createElement = React.createElement
        local v9 = {}
        local createElement_2 = React.createElement
        local v10 = {
            testId = "--chevron-button",
            tag = v4,
            onActivated = function() -- Line: 162; upvalues: TraversalTelemetry (upval), u10 (val), u49 (val)
                TraversalTelemetry.sendHistoryMenuButtonActionEvent({integration_id = "history_chevron", event_type = if u10 then "close" else "open"})
                u49()
            end,
            ref = u24,
        }
        local v11 = {}
        local createElement_3 = React.createElement
        local v12 = {}
        local ChevronLargeDown = if (not u10 or idleButtonStateIsDown)
            and (u10 or not idleButtonStateIsDown) then
            IconName.ChevronLargeUp
        else
            IconName.ChevronLargeDown
        v12.name = ChevronLargeDown
        v11.Chevron = createElement_3(Icon, v12)
        v9.ChevronButton = createElement_2(View, v10, v11)
        local createElement_4 = React.createElement
        v10 = {
            align = PopoverAlign.Start,
            anchorRef = a2 or u24,
            isOpen = u10,
            items = v6,
            onActivated = v5,
            onPressedOutside = u54,
            side = a1.menuSide,
            size = a1.menuSize,
        }
        v10.width = if not a2 then
            nil
        else
            if not a2.current then nil else UDim.new(0, a2.current.AbsoluteSize.X)
        v10.ref = v2
        v9.Menu = createElement_4(Menu, v10)

        return createElement(
            View,
            {tag = "auto-xy"},
            v9
        )
    end)
)