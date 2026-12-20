-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputSlider.useInputSliderCapture
-- Decompile time: 3.49 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local useSliderCapture = require(Foundation.Components.InternalSlider.useSliderCapture)

require(Foundation.Utility.Input.InputMode)

local OnChangeCallbackReason = require(Foundation.Enums.OnChangeCallbackReason)

return function(a1)
    -- Line: 39
    -- upvalues: React (val), OnChangeCallbackReason (val), useSliderCapture (val)
    -- types: a1: table
    local u4 = React.useRef(0)
    local useCallback = React.useCallback
    local v1 = {a1.getValue, a1.changeValue, a1.step, a1.range}
    local v2 = useCallback(
        function(a1_2, a2)
            -- Line: 42
            -- upvalues: a1 (val), OnChangeCallbackReason (upval)
            -- types: a1_2: number, a2: number
            if a1.step == nil then
                local v1 = a1.getValue()
                a2 = math.clamp(v1 + math.sign(a2 - v1) * 1, a1.range.Min, a1.range.Max)
            end

            a1.changeValue(a2, OnChangeCallbackReason.Keyboard)
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v3 = {a1.changeValue}
    local v4 = useCallback_2(
        function() -- Line: 52; upvalues: a1 (val), u4 (val), OnChangeCallbackReason (upval)
            a1.changeValue(u4.current, OnChangeCallbackReason.Keyboard)
        end,
        v3
    )
    local u28 = useSliderCapture({
        thumbCount = 1,
        isVertical = false,
        isListeningForCaptureKeys = false,
        getValue = a1.getValue,
        onStep = v2,
        range = a1.range,
        step = a1.step or 1,
        isDisabled = a1.isDisabled,
        lastInputMode = a1.lastInputMode,
        onExit = v4,
    })
    local useEffect = React.useEffect
    local v5 = {u28.isCaptured, a1.isFocused, u28.endCapture}

    useEffect(
        function() -- Line: 69; upvalues: u28 (val), a1 (val)
            if u28.isCaptured and a1.isFocused then
                u28.endCapture()
            end
        end,
        v5
    )

    local useCallback_3 = React.useCallback
    v5 = {a1.getValue, u28.startCapture}

    return {
        isCaptured = u28.isCaptured,
        startCapture = useCallback_3(
            function() -- Line: 75; upvalues: u4 (val), a1 (val), u28 (val)
                u4.current = a1.getValue()
                u28.startCapture()
            end,
            v5
        ),
        commitCapture = u28.endCapture,
        fieldRef = u28.focusTargetRef,
    }
end