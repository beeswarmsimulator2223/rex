-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.DesktopGameJoinCard.GamepadJoinFocusBehavior
-- Decompile time: 5.26 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local HoldToPlay = require(Parent.HoldToPlay)
local AppShortcutBarContext = (require(Parent.AppShortcutBar)).AppShortcutBarContext
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local ButtonHoldStateEnum = FocusNavigationUtils.ButtonHoldStateEnum
local useButtonHold = FocusNavigationUtils.useButtonHold
local Constants = HoldToPlay.Constants

return function(a1)
    -- Line: 21
    -- upvalues: ReactFocusNavigation (val), React (val), useButtonHold (val), Constants (val)
    -- upvalues: AppShortcutBarContext (val), ButtonHoldStateEnum (val), FocusNavigationEventNameEnum (val)
    -- types: a1: table
    local u3 = ReactFocusNavigation.useFocusedGuiObject()
    local u7 = React.useRef(a1.joinExperience)
    u7.current = a1.joinExperience
    local u14 = useButtonHold(Constants.SIGNAL_HOLD_INTENT_SECONDS, Constants.SIGNAL_HOLD_COMPLETE_SECONDS)
    local u17 = AppShortcutBarContext.useDispatchButtonHoldStarted()
    local u20 = AppShortcutBarContext.useDispatchButtonHoldEnded()
    local u24 = React.useRef(false)
    local u37 = true

    if u14.holdState ~= ButtonHoldStateEnum.HOLDING then
        u37 = true

        if u14.holdState ~= ButtonHoldStateEnum.JUST_PRESSED then
            u37 = u14.holdState == ButtonHoldStateEnum.COMPLETED
        end
    end

    local useEffect = React.useEffect
    local v1 = {u37, u14.holdProgress, u17, u20}

    useEffect(
        function()
            -- Line: 39
            -- upvalues: u24 (val), u37 (val), u17 (val), FocusNavigationEventNameEnum (upval), u14 (val), u20 (val)
            if not u24.current and u37 then
                u24.current = true
                u17(FocusNavigationEventNameEnum.HoldToJoinFriend, u14.holdProgress)

                return
            end

            if u24.current and not u37 then
                u20(FocusNavigationEventNameEnum.HoldToJoinFriend)

                u24.current = false
            end
        end,
        v1
    )

    local u55 = React.useRef(false)
    local useEffect_2 = React.useEffect
    local v2 = {u14.holdState, u14.cancelHold}

    useEffect_2(
        function() -- Line: 57; upvalues: u14 (val), ButtonHoldStateEnum (upval), u55 (val), u7 (val)
            if u14.holdState ~= ButtonHoldStateEnum.COMPLETED then
                u55.current = false
                return
            end

            if u55.current then
                return
            end

            u55.current = true
            u7.current()

            if u14.cancelHold then
                u14.cancelHold()
            end
        end,
        v2
    )

    local v3 = React.useMemo(
        function() -- Line: 72; upvalues: FocusNavigationEventNameEnum (upval)
            local v1 = {}
            v1[Enum.KeyCode.ButtonA] = FocusNavigationEventNameEnum.HoldToJoinFriend

            return v1
        end,
        {}
    )
    local useMemo_2 = React.useMemo
    local v4 = {u14.eventHandler}
    local u83 = ReactFocusNavigation.useEventHandlerMap(
        useMemo_2(
            function() -- Line: 78; upvalues: FocusNavigationEventNameEnum (upval), u14 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.HoldToJoinFriend] = {handler = u14.eventHandler}

                return v1
            end,
            v4
        ),
        (ReactFocusNavigation.useEventMap(v3))
    )
    local useEffect_3 = React.useEffect
    local v5 = {u83, a1.tileRef, a1.cardRef, u3}

    useEffect_3(
        function() -- Line: 90; upvalues: u83 (val), a1 (val), u3 (val)
            if not u83 then
                return
            end

            local current = a1.tileRef.current
            local current_2 = if not a1.cardRef then nil else a1.cardRef.current
            local v1 = nil

            if u3 then
                local v2 = current

                if v2 then
                    v2 = true

                    if u3 ~= current then
                        v2 = u3:IsDescendantOf(current)
                    end
                end

                local v3 = current_2

                if v3 then
                    v3 = true

                    if u3 ~= current_2 then
                        v3 = u3:IsDescendantOf(current_2)
                    end
                end

                if v2 or v3 then
                    v1 = u3
                end
            end

            u83(v1)

            return function() -- Line: 105; upvalues: u83 (upval)
                u83(nil)
            end
        end,
        v5
    )

    return nil
end