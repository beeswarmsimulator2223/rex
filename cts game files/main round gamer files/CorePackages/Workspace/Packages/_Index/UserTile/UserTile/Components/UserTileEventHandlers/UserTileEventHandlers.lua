-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserTile.UserTile.Components.UserTileEventHandlers.UserTileEventHandlers
-- Decompile time: 11.50 ms

local Parent = script:FindFirstAncestor("UserTile").Parent
local React = require(Parent.React)
local HoldDetector = require(Parent.HoldToPlay).HoldDetector
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local InputHandlers = require(Parent.InputHandlers)

require(Parent.FocusNavigationUtils)

local u22 = {primary = Enum.KeyCode.ButtonA, secondary = Enum.KeyCode.ButtonX}

return function(a1)
    -- Line: 32
    -- upvalues: React (val), u22 (val), InputHandlers (val), ReactFocusNavigation (val), HoldDetector (val)
    -- types: a1: table
    local tileRef = a1.tileRef
    local buttons = a1.buttons
    local onTileActivated = a1.onTileActivated
    local u7 = React.useRef(false)
    local useCallback = React.useCallback
    local v1 = {a1.setDisabledForHold}
    local v2 = useCallback(
        function(a1_2) -- Line: 39; upvalues: u7 (val), a1 (val); types: a1_2: boolean
            u7.current = a1_2

            if a1.setDisabledForHold then
                a1.setDisabledForHold(a1_2)
            end
        end,
        v1
    )
    local v3 = {buttons}
    local u19, u20 = React.useMemo(
        function() -- Line: 46; upvalues: buttons (val)
            if buttons then
                return buttons[#buttons], buttons[#buttons - 1]
            end

            return nil, nil
        end,
        v3
    )
    local v4 = {onTileActivated}
    v3 = React.useCallback(
        function() -- Line: 53; upvalues: u7 (val), onTileActivated (val)
            if u7.current then
                return
            end

            onTileActivated()
        end,
        v4
    )
    local v5 = {u19}
    local v6 = React.useCallback(
        function() -- Line: 60; upvalues: u19 (val)
            if u19 and u19.onActivated then
                u19.onActivated()
            end
        end,
        v5
    )
    local v7 = {u20}
    local u38 = React.useCallback(
        function() -- Line: 66; upvalues: u20 (val)
            if u20 and u20.onActivated then
                u20.onActivated()
            end
        end,
        v7
    )
    local v8 = {u20, u38}
    v5, v7 = React.useMemo(
        function() -- Line: 72; upvalues: u20 (val), u22 (upval), InputHandlers (upval), u38 (val)
            local focusEventName

            if not (if not u20 then nil else u20.focusEventName) then
                return {}, {}
            end

            local v1 = {[u22.secondary] = focusEventName}
            local v2 = {}
            v2[focusEventName] = {handler = InputHandlers.onRelease(u38)}

            return v1, v2
        end,
        v8
    )
    local u55 = ReactFocusNavigation.useEventHandlerMap(v7, (ReactFocusNavigation.useEventMap(v5)))
    local v9 = {u55, tileRef}

    React.useEffect(
        function() -- Line: 94; upvalues: u55 (val), tileRef (val)
            if u55 and tileRef then
                u55(tileRef.current)
            end

            return function() -- Line: 98; upvalues: u55 (upval)
                u55(nil)
            end
        end,
        v9
    )

    local useEffect_2 = React.useEffect
    v9 = {a1.setDisabledForHold, tileRef}

    useEffect_2(
        function() -- Line: 107; upvalues: tileRef (val), u7 (val), a1 (val), u22 (upval)
            if not tileRef then
                return
            end

            local current = tileRef.current

            if not current then
                return
            end

            local u8 = current.SelectionLost:Connect(function() -- Line: 115; upvalues: u7 (upval), a1 (upval)
                if not u7.current then
                    return
                end

                u7.current = false

                if a1.setDisabledForHold then
                    a1.setDisabledForHold(false)
                end
            end)
            local u13 = current.InputBegan:Connect(function(a1_2)
                -- Line: 125
                -- upvalues: u22 (upval), u7 (upval), a1 (upval)
                local UserInputType = a1_2.UserInputType
                local v1 = true

                if UserInputType ~= Enum.UserInputType.MouseButton1 then
                    v1 = UserInputType == Enum.UserInputType.Touch
                end

                local v2 = a1_2.KeyCode == u22.primary

                if a1_2.UserInputState == Enum.UserInputState.Begin then
                    if not v1 and not v2 then
                        return
                    end

                    if not u7.current then
                        return
                    end

                    u7.current = false

                    if a1.setDisabledForHold then
                        a1.setDisabledForHold(false)
                    end
                end
            end)

            return function() -- Line: 134; upvalues: u8 (val), u13 (val)
                u8:Disconnect()
                u13:Disconnect()
            end
        end,
        v9
    )

    local focusEventName = u19 and u19.focusEventName or nil

    if tileRef.current and focusEventName then
        return (React.createElement(
            HoldDetector,
            {
                guiObject = tileRef.current,
                onHoldDetected = v6,
                onRegularActivated = v3,
                setDisabledForHold = v2,
                keyCode = u22.primary,
                focusNavigationEventName = focusEventName,
                disableRegularActionOnHoldIntent = a1.disableRegularActionOnHoldIntent,
            }
        ))
    end

    return nil
end