-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useButtonHold
-- Decompile time: 7.46 ms

local FocusNavigationUtils = script:FindFirstAncestor("FocusNavigationUtils")
local Parent = FocusNavigationUtils.Parent
local ArgCheck = require(Parent.ArgCheck)
local ButtonHoldStateEnum = require(FocusNavigationUtils.ButtonHoldStateEnum)
local ButtonHoldCompletedSignal = require(FocusNavigationUtils.ButtonHoldCompletedSignal)
local FFlagEnableFocusNavTelemetry = require(Parent.SharedFlags).FFlagEnableFocusNavTelemetry
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)

local function useFakeCancelHoldAfterBlur(a1, a2, a3) -- Line: 21; upvalues: React (val); types: a1: userdata?
    local v1 = {a2, a3}
    local u9 = React.useCallback(
        function() -- Line: 22; upvalues: a2 (val), a3 (val)
            a2({eventData = {UserInputState = Enum.UserInputState.End}})
            a3()
        end,
        v1
    )
    local v2 = {a1, u9}

    React.useEffect(
        function() -- Line: 34; upvalues: a1 (val), u9 (val)
            if a1 and a1:IsA("GuiObject") then
                local u11 = a1.SelectionLost:Connect(u9)
                return function() -- Line: 37; upvalues: u11 (val)
                    u11:Disconnect()
                end
            end

            return function() -- Line: 41
            end
        end,
        v2
    )
end

return function(a1, a2, a3)
    -- Line: 45
    -- upvalues: ArgCheck (val), React (val), ButtonHoldStateEnum (val), FFlagEnableFocusNavTelemetry (val)
    -- upvalues: ButtonHoldCompletedSignal (val), InputHandlers (val), useFakeCancelHoldAfterBlur (val)
    -- types: a1: number, a2: number, a3: boolean?
    ArgCheck.assert(a1 >= 0, "signalHoldIntentSeconds must be greater than or equal to 0")
    ArgCheck.assert(a2 > 0, "signalHoldCompleteSeconds must be greater than 0")
    ArgCheck.assert(a1 < a2, "signalHoldIntentSeconds should be less than signalHoldCompleteSeconds")

    local v1, u38 = React.useState(ButtonHoldStateEnum.NOT_HELD)
    local u42 = React.useRef(nil)
    local u46, u47 = React.useBinding(0)
    local v2, u52 = React.useState(nil)
    local u59 = nil

    if FFlagEnableFocusNavTelemetry then
        u59 = React.useRef(nil)
    end

    local v3 = React.useCallback(
        function() -- Line: 66; upvalues: u42 (val), u38 (val), ButtonHoldStateEnum (upval)
            u42.current = tick()
            u38(ButtonHoldStateEnum.JUST_PRESSED)
        end,
        {}
    )
    local v4 = {u46, a1}
    local v5 = React.useCallback(
        function(a1_2)
            -- Line: 71
            -- upvalues: ArgCheck (upval), u42 (val), u47 (val), u46 (val), a1 (val), u38 (val)
            -- upvalues: ButtonHoldStateEnum (upval)
            local v1 = tick()
            ArgCheck.assert(u42.current ~= nil, "startTime.current should not be nil")

            if u42.current then
                ArgCheck.assert(u42.current <= v1, "startTime.current should be less than or equal to tick()")
                u47(v1 - u42.current)
            end

            if a1 <= (u46:getValue()) then
                u38(ButtonHoldStateEnum.HOLDING)
            end
        end,
        v4
    )
    local v6 = {a2}
    local v7 = React.useCallback(
        function()
            -- Line: 86
            -- upvalues: u47 (val), a2 (val), u42 (val), u38 (val), ButtonHoldStateEnum (upval)
            -- upvalues: FFlagEnableFocusNavTelemetry (upval), u59 (ref), ButtonHoldCompletedSignal (upval)
            u47(a2)

            u42.current = nil
            u38(ButtonHoldStateEnum.COMPLETED)

            if FFlagEnableFocusNavTelemetry and u59 and u59.current then
                local current = u59.current
                ButtonHoldCompletedSignal:fire(current.eventName, current.keyCode, current.userInputType)
            end
        end,
        v6
    )
    v4 = React.useCallback(
        function() -- Line: 96; upvalues: u47 (val), u42 (val), u38 (val), ButtonHoldStateEnum (upval)
            u47(0)

            u42.current = nil
            u38(ButtonHoldStateEnum.NOT_HELD)
        end,
        {}
    )
    local u109 = React.useCallback(
        InputHandlers.handleInput({
            hold = {durationSeconds = a2, onStep = v5, onComplete = v7, allowReleaseAfterHold = a3},
            onPress = v3,
            onRelease = v4,
        }),
        {v4, v5, v7, a2, a3}
    )
    local v8 = {u109}
    local v9 = React.useCallback(
        function(a1) -- Line: 122; upvalues: u52 (val), FFlagEnableFocusNavTelemetry (upval), u59 (ref), u109 (val)
            u52(a1.targetInstance)

            if FFlagEnableFocusNavTelemetry and u59 and a1.eventName then
                u59.current = {
                    eventName = a1.eventName,
                    keyCode = if not a1.eventData then nil else a1.eventData.KeyCode,
                    userInputType = if not a1.eventData then nil else a1.eventData.UserInputType,
                }
            end

            u109(a1)
        end,
        v8
    )

    useFakeCancelHoldAfterBlur(v2, u109, v4)

    return {
        eventHandler = v9,
        holdState = v1,
        holdTime = u46,
        holdProgress = u46:map(function(a1) -- Line: 140; upvalues: a2 (val); types: a1: number
            return a1 / a2
        end),
        cancelHold = v4,
    }
end