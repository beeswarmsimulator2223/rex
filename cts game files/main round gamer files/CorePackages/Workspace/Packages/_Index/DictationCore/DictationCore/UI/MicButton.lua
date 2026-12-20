-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.UI.MicButton
-- Decompile time: 4.61 ms

local DictationCore = script:FindFirstAncestor("DictationCore")
local Parent = DictationCore.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DictationState = (require(DictationCore.Dictation.useDictation)).DictationState
local DictationMode = require(DictationCore.Dictation.DictationMode)
local DictationInputMode = require(DictationCore.Dictation.DictationInputMode)
local DictationAffordances = require(script.Parent.DictationAffordances)
local CountdownRing = require(script.Parent.CountdownRing)
local StopCountdownButton = require(script.Parent.StopCountdownButton)
local useLongPress = require(script.Parent.useLongPress)
local FFlagDictationMicKeepsFocus = require(DictationCore.Flags.FFlagDictationMicKeepsFocus)
local useSignalState = SignalsReact.useSignalState
local u58 = Signals.createSignal(false)

local function noop() -- Line: 50
end

return React.memo(function(a1)
    -- Line: 75
    -- upvalues: DictationInputMode (val), DictationMode (val), useSignalState (val), u58 (val), React (val)
    -- upvalues: DictationState (val), useLongPress (val), DictationAffordances (val), Foundation (val)
    -- upvalues: FFlagDictationMicKeepsFocus (val), StopCountdownButton (val), noop (val), CountdownRing (val)
    -- types: a1: table
    local v1
    local getDictationState = a1.getDictationState
    local onStart = a1.onStart
    local onStop = a1.onStop
    local inputMode = a1.inputMode or DictationInputMode.Standard
    local isDictationEligible = if a1.isDictationEligible ~= nil then a1.isDictationEligible else true
    local Continuous = if inputMode ~= DictationInputMode.Continuous then
        DictationMode.Standard
    else
        DictationMode.Continuous
    local v2 = useSignalState(getDictationState)
    local v3 = useSignalState(a1.getIsMicInUseElsewhere or u58)
    local v4 = {getDictationState, onStart, onStop, Continuous}
    local v5 = React.useCallback(
        function()
            -- Line: 90
            -- upvalues: getDictationState (val), DictationState (upval), onStart (val), Continuous (val), onStop (val)
            if (getDictationState(false)) == DictationState.Idle then
                onStart(Continuous)
                return
            end

            onStop()
        end,
        v4
    )
    local v6 = {getDictationState, onStart}
    local v7 = React.useCallback(
        function()
            -- Line: 98
            -- upvalues: getDictationState (val), DictationState (upval), onStart (val), DictationMode (upval)
            if (getDictationState(false)) == DictationState.Idle then
                onStart(DictationMode.Continuous)
            end
        end,
        v6
    )
    v4 = useLongPress({
        onLongPress = if inputMode ~= DictationInputMode.Hybrid then nil else v7,
        onTap = v5,
    })
    v6 = {
        isRecording = v2 == DictationState.Recording,
        isTranscribing = v2 == DictationState.Transcribing,
        isListening = v2 == DictationState.Listening,
        isMicInUseElsewhere = v3,
        isDictationEligible = isDictationEligible,
        onMicTap = v5,
        dictation = {cancel = v5},
        micGestureHandlers = v4,
    }
    local v8 = DictationAffordances.deriveMicSendButton(
        v6,
        {
            hasEmptyInputText = true,
            idleSendIcon = Foundation.Enums.IconName.Microphone,
            idleSendVariant = Foundation.Enums.ButtonVariant.Utility,
            idleSendDisabled = not isDictationEligible,
        }
    )
    local useLongPressOverlay = v8.useLongPressOverlay

    if not FFlagDictationMicKeepsFocus and v6.isRecording then
        return React.createElement(
            StopCountdownButton,
            {countdownProgress = a1.countdownProgress, onActivated = onStop}
        )
    end

    local isRecording = FFlagDictationMicKeepsFocus and v6.isRecording
    local countdownProgress = a1.countdownProgress
    local createElement_2 = React.createElement
    local IconButton = Foundation.IconButton
    local v9 = {isCircular = true}
    local StopSmall = if not isRecording then
        v8.icon
    else
        Foundation.Enums.IconName.StopSmall
    v9.icon = StopSmall
    local size = a1.size or Foundation.Enums.InputSize.Small
    v9.size = size
    local Utility = if not isRecording then
        v8.variant
    else
        Foundation.Enums.ButtonVariant.Utility
    v9.variant = Utility
    v9.testId = a1.testId
    v9.isDisabled = v8.isDisabled
    v9.Selectable = if not useLongPressOverlay then nil else false
    v9.onActivated = not useLongPressOverlay and v8.onActivated or noop
    v9.tag = a1.tag
    local v10 = createElement_2(IconButton, v9)

    if not FFlagDictationMicKeepsFocus and v4 == nil then
        return v10
    end

    local createElement_3 = React.createElement
    local v11 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Size = UDim2.new(),
    }
    local v12 = {
        Progress = if not isRecording or countdownProgress == nil then
            nil
        else
            React.createElement(
                CountdownRing,
                {countdownProgress = countdownProgress}
            ),
        Button = v10,
    }

    if not useLongPressOverlay or v4 == nil then
        v1 = nil
    else
        local createElement_5 = React.createElement
        local v13 = {
            Active = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Text = "",
            ZIndex = 2,
            Selectable = true,
        }
        v13[React.Event.Activated] = v4[React.Event.Activated]
        v13[React.Event.InputBegan] = v4[React.Event.InputBegan]
        v13[React.Event.InputEnded] = v4[React.Event.InputEnded]
        v1 = createElement_5("TextButton", v13)
    end

    v12.HoldTarget = v1

    return createElement_3("Frame", v11, v12)
end)