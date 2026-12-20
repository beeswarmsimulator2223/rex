-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InputSlider.useTypedValueSteps
-- Decompile time: 5.29 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local calculateAdjacentStepValue = require(Foundation.Components.InternalSlider.calculateAdjacentStepValue)
local formatInputSliderValue = require(script.Parent.formatInputSliderValue)
local Services = require(Foundation.Utility.Wrappers.Services)
local OnChangeCallbackReason = require(Foundation.Enums.OnChangeCallbackReason)
local SliderStepDirection = require(Foundation.Components.InternalSlider.SliderStepDirection)

local function parseTypedValue(a1) -- Line: 29; types: a1: string
    local v1 = tonumber(a1)

    if v1 ~= v1 then
        return nil
    end

    return v1
end

local function getArrowKeyDirection(a1) -- Line: 38; upvalues: SliderStepDirection (val)
    if a1 == Enum.KeyCode.Up then
        return SliderStepDirection.Increment
    end

    if a1 == Enum.KeyCode.Down then
        return SliderStepDirection.Decrement
    end

    return nil
end

return function(a1)
    -- Line: 55
    -- upvalues: React (val), formatInputSliderValue (val), calculateAdjacentStepValue (val), SliderStepDirection (val)
    -- upvalues: OnChangeCallbackReason (val), Services (val)
    -- types: a1: table
    local useCallback = React.useCallback
    local v1 = {a1.getValue, a1.changeValue, a1.range, a1.step, a1.defaultStep}
    local u10 = useCallback(
        function(a1_2, a2)
            -- Line: 56
            -- upvalues: a1 (val), formatInputSliderValue (upval), calculateAdjacentStepValue (upval)
            -- upvalues: SliderStepDirection (upval), OnChangeCallbackReason (upval)
            -- types: a1_2: userdata
            local v1, v2
            local v3 = a1.getValue()

            if not (a1_2.Text ~= formatInputSliderValue(v3)) then
                v1 = nil
            else
                v2 = tonumber(a1_2.Text)
                v1 = if v2 == v2 then v2 else nil
            end

            local v4 = if not v1 then
                v3
            else
                math.clamp(v1, a1.range.Min, a1.range.Max)
            v2 = if not a1.step then
                math.clamp(v4 + (if a2 ~= SliderStepDirection.Increment then -a1.defaultStep else a1.defaultStep), a1.range.Min, a1.range.Max)
            else
                calculateAdjacentStepValue(v4, a2, a1.range, a1.step)
            local v5 = formatInputSliderValue(v2)
            a1_2.Text = v5
            a1_2.CursorPosition = utf8.len(v5) + 1
            a1_2.SelectionStart = -1

            a1.changeValue(v2, OnChangeCallbackReason.Keyboard)
        end,
        v1
    )
    local useEffect = React.useEffect
    local v2 = {a1.isTyping, a1.isDisabled, a1.textBoxRef, u10}

    useEffect(
        function() -- Line: 80; upvalues: a1 (val), Services (upval), SliderStepDirection (upval), u10 (val)
            if a1.isTyping and not a1.isDisabled then
                local u10_2 = Services.UserInputService.InputBegan:Connect(function(a1_2)
                    -- Line: 85
                    -- upvalues: SliderStepDirection (upval), a1 (upval), u10 (upval)
                    -- types: a1_2: userdata
                    local KeyCode = a1_2.KeyCode
                    local Increment = if KeyCode ~= Enum.KeyCode.Up then
                        if KeyCode ~= Enum.KeyCode.Down then
                            nil
                        else
                            SliderStepDirection.Decrement
                    else
                        SliderStepDirection.Increment
                    local current = a1.textBoxRef.current

                    if Increment ~= nil and current ~= nil and current:IsFocused() then
                        u10(current, Increment)
                    end
                end)
                return function() -- Line: 92; upvalues: u10_2 (val)
                    u10_2:Disconnect()
                end
            end
        end,
        v2
    )
end