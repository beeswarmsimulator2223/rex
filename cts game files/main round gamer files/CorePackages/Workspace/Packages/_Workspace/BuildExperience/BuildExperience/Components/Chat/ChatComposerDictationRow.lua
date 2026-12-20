-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatComposerDictationRow
-- Decompile time: 8.63 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Components = require(Parent.DictationCore.Components)
local ReactOtter = require(Parent.ReactOtter)
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens
local u30 = {0.37, 0, 0.63, 1}

local function useSecondsLeft(a1) -- Line: 42; upvalues: React (val)
    local v1 = if a1 == nil then nil else a1:getValue()
    local v2, u10 = React.useState(v1)
    local v3 = {a1}

    React.useEffect(
        function() -- Line: 45; upvalues: a1 (val), u10 (val), React (upval)
            if a1 == nil then
                u10(nil)
                return nil
            end

            u10(a1:getValue())

            return React.__subscribeToBinding(a1, u10)
        end,
        v3
    )

    return v2
end

local function usePulse(a1) -- Line: 57; upvalues: ReactOtter (val), React (val), u30 (val); types: a1: boolean
    local v1, u5 = ReactOtter.useAnimatedBinding(0)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 59; upvalues: a1 (val), u5 (val), ReactOtter (upval), u30 (upval)
            local v1

            if not a1 then
                u5((ReactOtter.instant(0)))
                return nil
            end

            local u8 = {duration = 0.5, easingStyle = u30}
            local u10 = {}

            for i = 0, 2 do
                v1 = i * 1
                table.insert(
                    u10,
                    (task.delay(
                        v1,
                        function() -- Line: 71; upvalues: u5 (upval), ReactOtter (upval), u8 (val)
                            u5((ReactOtter.ease(1, u8)))
                        end
                    ))
                )

                table.insert(
                    u10,
                    (task.delay(
                        v1 + 0.5,
                        function() -- Line: 77; upvalues: u5 (upval), ReactOtter (upval), u8 (val)
                            u5((ReactOtter.ease(0, u8)))
                        end
                    ))
                )
            end

            return function() -- Line: 82; upvalues: u10 (val)
                for i, j in u10 do
                    pcall(task.cancel, j)
                end
            end
        end,
        v2
    )

    return v1
end

return function(a1)
    -- Line: 92
    -- upvalues: useTokens (val), useSecondsLeft (val), usePulse (val), React (val), View (val), IconButton (val)
    -- upvalues: IconName (val), InputSize (val), ButtonVariant (val), Components (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useSecondsLeft(a1.countdownSeconds)
    local v3 = if not a1.isRecording then
        nil
    else
        if v2 == nil then
            nil
        else
            if not (v2 > 1) then nil else if not (v2 <= 4) then nil else v2 - 1
    local isRecording = a1.isRecording

    if isRecording then
        isRecording = false

        if v2 ~= nil then
            isRecording = false

            if v2 >= 1 then
                isRecording = v2 <= 3
            end
        end
    end

    local u25 = usePulse(isRecording)
    local Shift_400 = v1.Color.Shift.Shift_400
    local v4 = {u25, Shift_400}
    local v5 = React.useMemo(
        function() -- Line: 104; upvalues: u25 (val), Shift_400 (val)
            return u25:map(function(a1) -- Line: 105; upvalues: Shift_400 (upval); types: a1: number
                return {
                    Color3 = Shift_400.Color3,
                    Transparency = 1 - a1 * (1 - Shift_400.Transparency),
                }
            end)
        end,
        v4
    )
    local createElement = React.createElement
    local v6 = {
        LayoutOrder = a1.LayoutOrder,
        tag = {
            ["row align-y-center gap-xsmall"] = true,
            ["size-full-0 auto-y"] = a1.fillsWidth,
            ["auto-xy"] = not a1.fillsWidth,
        },
    }
    local v7 = {
        Cancel = React.createElement(
            IconButton,
            {
                LayoutOrder = 1,
                isCircular = true,
                testId = "ChatComposer.Dictation.Cancel",
                icon = IconName.X,
                onActivated = a1.onCancel,
                size = InputSize.Small,
                variant = ButtonVariant.Standard,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v8 = {LayoutOrder = 2}
    local v9 = if not a1.fillsWidth then
        UDim2.fromOffset(v1.Size.Size_2800, v1.Size.Size_600)
    else
        UDim2.fromOffset(0, v1.Size.Size_600)
    v8.Size = v9
    v8.tag = if not a1.fillsWidth then nil else "fill"
    v7.Waveform = createElement_3(
        View,
        v8,
        {
            Bars = React.createElement(
                Components.Waveform,
                {isActive = a1.isRecording, audioDeviceInput = a1.audioDeviceInput}
            ),
        }
    )
    local createElement_5 = React.createElement
    v9 = {}
    local v10 = if v3 == nil then
        React.createElement(
            IconButton,
            {
                isCircular = true,
                testId = "ChatComposer.Dictation.Stop",
                icon = IconName.StopSmall,
                isDisabled = not a1.isRecording,
                onActivated = a1.onStop,
                size = InputSize.Small,
                variant = ButtonVariant.Standard,
            }
        )
    else
        React.createElement(
            View,
            {
                tag = "row align-x-center align-y-center radius-circle",
                testId = "ChatComposer.Dictation.Stop",
                Size = UDim2.fromOffset(v1.Size.Size_800, v1.Size.Size_800),
                backgroundStyle = v1.Color.ActionStandard.Background,
                onActivated = a1.onStop,
                selection = {Selectable = true},
            },
            {
                Seconds = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-title-medium",
                        testId = "ChatComposer.Dictation.Countdown",
                        Text = tostring(v3),
                        textStyle = v1.Color.ActionStandard.Foreground,
                    }
                ),
            }
        )
    v9.Button = v10
    v9.Pulse = if not isRecording then
        nil
    else
        React.createElement(
            View,
            {
                ZIndex = 2,
                tag = "radius-circle",
                testId = "ChatComposer.Dictation.StopPulse",
                Size = UDim2.fromOffset(v1.Size.Size_800, v1.Size.Size_800),
                backgroundStyle = v5,
            }
        )
    v7.Stop = createElement_5(
        View,
        {LayoutOrder = 3, tag = "auto-xy"},
        v9
    )
    v7.Send = React.createElement(
        IconButton,
        {
            LayoutOrder = 4,
            isCircular = true,
            testId = "ChatComposer.Dictation.Send",
            icon = IconName.ArrowWideShortUp,
            isDisabled = a1.isSendDisabled,
            onActivated = a1.onSend,
            size = InputSize.Small,
            variant = ButtonVariant.Emphasis,
        }
    )

    return createElement(View, v6, v7)
end