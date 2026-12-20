-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HoldToPlay.HoldToPlay.HoldDetector
-- Decompile time: 4.73 ms

local HoldToPlay = script:FindFirstAncestor("HoldToPlay")
local Parent = HoldToPlay.Parent
local React = require(Parent.React)
local useSelected = require(Parent.GuiObjectUtils).useSelected
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local AppShortcutBarContext = require(Parent.AppShortcutBar).AppShortcutBarContext
local useButtonHold = FocusNavigationUtils.useButtonHold
local ButtonHoldStateEnum = FocusNavigationUtils.ButtonHoldStateEnum
local Constants = require(HoldToPlay.Constants)

local function HoldDetectorForSelectedObject(a1)
    -- Line: 30
    -- upvalues: React (val), useButtonHold (val), Constants (val), AppShortcutBarContext (val)
    -- upvalues: ButtonHoldStateEnum (val), ReactFocusNavigation (val)
    -- types: a1: table
    local v1, u5 = React.useState(nil)
    local v2, u10 = React.useState(nil)
    local keyCode = v1

    if not keyCode then
        keyCode = a1.keyCode
    end

    local focusNavigationEventName = v2

    if not focusNavigationEventName then
        focusNavigationEventName = a1.focusNavigationEventName
    end

    local u20 = React.useRef(false)
    local u24 = React.useRef(false)
    local u31 = useButtonHold(Constants.SIGNAL_HOLD_INTENT_SECONDS, Constants.SIGNAL_HOLD_COMPLETE_SECONDS, true)
    local u34 = AppShortcutBarContext.useDispatchButtonHoldStarted()
    local u37 = AppShortcutBarContext.useDispatchButtonHoldEnded()
    local u50 = true

    if u31.holdState ~= ButtonHoldStateEnum.HOLDING then
        u50 = true

        if u31.holdState ~= ButtonHoldStateEnum.JUST_PRESSED then
            u50 = u31.holdState == ButtonHoldStateEnum.COMPLETED
        end
    end

    local u60 = true

    if u31.holdState ~= ButtonHoldStateEnum.HOLDING then
        u60 = u31.holdState == ButtonHoldStateEnum.COMPLETED
    end

    local u66 = a1.disableRegularActionOnHoldIntent == true
    local useEffect = React.useEffect
    local v3 = {}
    local setDisabledForHold = a1.setDisabledForHold
    v3[1] = u50
    v3[2] = setDisabledForHold
    v3[3] = if not u66 then false else u60

    useEffect(
        function() -- Line: 60; upvalues: u66 (val), a1 (val), u60 (val), u50 (val)
            if not u66 then
                if not u50 and a1.setDisabledForHold then
                    a1.setDisabledForHold(false)
                end
            elseif a1.setDisabledForHold then
                a1.setDisabledForHold(u60)
            end

            return function() -- Line: 70; upvalues: a1 (upval), u66 (upval), u60 (upval)
                if a1.setDisabledForHold and (not u66 or not u60) then
                    a1.setDisabledForHold(false)
                end
            end
        end,
        v3
    )

    local useEffect_2 = React.useEffect
    v3 = {
        u50,
        u31.holdProgress,
        u34,
        u37,
        a1.focusNavigationEventName,
        a1.keyCode,
        focusNavigationEventName,
        keyCode,
    }

    useEffect_2(
        function()
            -- Line: 90
            -- upvalues: u20 (val), u50 (val), a1 (val), u34 (val), u31 (val), u5 (val), u10 (val)
            -- upvalues: focusNavigationEventName (val), u37 (val), u24 (val)
            if not u20.current and u50 then
                u20.current = true

                if a1.focusNavigationEventName then
                    u34(a1.focusNavigationEventName, u31.holdProgress)
                end

                u5(a1.keyCode)
                u10(a1.focusNavigationEventName)

                return
            end

            if u20.current and not u50 then
                if focusNavigationEventName then
                    u37(focusNavigationEventName)
                end

                u5(nil)
                u10(nil)

                u20.current = false

                if u24.current then
                    u24.current = false
                end
            end
        end,
        v3
    )

    local u152 = false

    if u31.holdState == ButtonHoldStateEnum.COMPLETED then
        u152 = u24.current == false
    end

    local useEffect_3 = React.useEffect
    local v4 = {u152, a1.onHoldDetected, a1.guiObject, a1.setDisabledForHold, u66}

    useEffect_3(
        function() -- Line: 128; upvalues: u152 (val), a1 (val), u24 (val), u66 (val)
            if u152 and a1.onHoldDetected then
                u24.current = true

                if a1.setDisabledForHold and not u66 then
                    a1.setDisabledForHold(true)
                end

                a1.onHoldDetected(a1.guiObject)
            end
        end,
        v4
    )

    v4 = {keyCode, focusNavigationEventName}
    local v5 = React.useMemo(
        function() -- Line: 149; upvalues: keyCode (val), focusNavigationEventName (val)
            if keyCode and focusNavigationEventName then
                return {[keyCode] = focusNavigationEventName}
            end

            return {}
        end,
        v4
    )
    local useMemo_2 = React.useMemo
    local v6 = {u31.eventHandler, focusNavigationEventName}
    local u193 = ReactFocusNavigation.useEventHandlerMap(
        useMemo_2(
            function() -- Line: 159; upvalues: focusNavigationEventName (val), u31 (val)
                if not focusNavigationEventName then
                    return {}
                end

                local v1 = {}
                v1[focusNavigationEventName] = {handler = u31.eventHandler}

                return v1
            end,
            v6
        ),
        (ReactFocusNavigation.useEventMap(v5))
    )
    local useEffect_4 = React.useEffect
    local v7 = {u193, a1.guiObject}

    useEffect_4(
        function() -- Line: 175; upvalues: u193 (val), a1 (val)
            if u193 then
                u193(a1.guiObject)
            end

            return function() -- Line: 179; upvalues: u193 (upval)
                u193(nil)
            end
        end,
        v7
    )

    return nil
end

return React.memo(function(a1)
    -- Line: 187
    -- upvalues: useSelected (val), React (val), HoldDetectorForSelectedObject (val)
    -- types: a1: table
    if useSelected({current = a1.guiObject}) then
        return React.createElement(HoldDetectorForSelectedObject, a1)
    end

    return nil
end)