-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatComposerDictationButton
-- Decompile time: 18.46 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Components = require(Parent.DictationCore.Components)
local Constants = require(Parent.DictationCore.Constants)
local LinkingProtocol = require(Parent.LinkingProtocol)
local AutoDismissSnackbar = require(BuildExperience.Components.AutoDismissSnackbar.AutoDismissSnackbar)
local GetPlayButtonStore = require(BuildExperience.Stores.GetPlayButtonStore)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagExpChatDictationU13PolicyToast = require(BuildExperience.Flags.FFlagExpChatDictationU13PolicyToast)
local FFlagBuildExperienceComposerDictationRecordingRow = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictationRecordingRow)
local dictationU13NoticeLatch = require(BuildExperience.utils.dictationU13NoticeLatch)
local dictationU13PolicyLatch = require(BuildExperience.utils.dictationU13PolicyLatch)
local isLocalUserUnder13 = require(BuildExperience.utils.isLocalUserUnder13)

require(script.Parent.createComposerDictationTelemetry)

local ChatComposerDictationRow = require(script.Parent.ChatComposerDictationRow)
local useChatComposerDictation = require(script.Parent.useChatComposerDictation)

require(script.Parent.useReleaseFocusOnDownSwipe)

local DictationState = Constants.DictationState
local default = LinkingProtocol.LinkingProtocol.default
local SettingsRoute = LinkingProtocol.Enums.SettingsRoute
local DictationErrorReason = Constants.DictationErrorReason
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 65
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), DictationErrorReason (val)
    -- upvalues: default (val), SettingsRoute (val), FFlagExpChatDictationU13PolicyToast (val)
    -- upvalues: dictationU13NoticeLatch (val), isLocalUserUnder13 (val), dictationU13PolicyLatch (val)
    -- upvalues: FFlagBuildExperienceComposerDictationRecordingRow (val), useChatComposerDictation (val)
    -- upvalues: SignalsReact (val), DictationState (val), GetPlayButtonStore (val), Constants (val), Foundation (val)
    -- upvalues: ChatComposerDictationRow (val), Components (val), AutoDismissSnackbar (val)
    -- types: a1: table
    local u43, v1, v2, v3, v4
    local u15 = useLocalization({
        failed = LocalizationStrings.CHAT_DICTATION_FAILED,
        listening = LocalizationStrings.CHAT_COMPOSER_DICTATION_LISTENING,
        languageUnsupported = LocalizationStrings.CHAT_DICTATION_LANGUAGE_UNSUPPORTED,
        noMicAccess = LocalizationStrings.CHAT_DICTATION_NO_MIC_ACCESS,
        openSettings = LocalizationStrings.CHAT_OPEN_SETTINGS,
        u13Notice = LocalizationStrings.CHAT_DICTATION_U13_BODY,
    })
    local onNoticeChanged = a1.onNoticeChanged
    local u20 = React.useRef(nil)
    local v5 = {onNoticeChanged}
    local u26 = React.useCallback(
        function() -- Line: 78; upvalues: u20 (val), onNoticeChanged (val)
            if u20.current ~= nil then
                pcall(task.cancel, u20.current)

                u20.current = nil
            end

            if onNoticeChanged ~= nil then
                onNoticeChanged(nil)
            end
        end,
        v5
    )
    local v6 = {onNoticeChanged}
    local u32 = React.useCallback(
        function(a1, a2) -- Line: 87; upvalues: onNoticeChanged (val), u20 (val); types: a1: string, a2: number
            if onNoticeChanged == nil then
                return
            end

            if u20.current ~= nil then
                pcall(task.cancel, u20.current)
            end

            onNoticeChanged(a1)

            u20.current = task.delay(
                a2,
                function() -- Line: 95; upvalues: u20 (upval), onNoticeChanged (upval)
                    u20.current = nil
                    onNoticeChanged(nil)
                end
            )
        end,
        v6
    )
    local v7 = {u26}

    React.useEffect(
        function() -- Line: 100; upvalues: u26 (val)
            return u26
        end,
        v7
    )

    v5, u43 = React.useState(nil)
    local u47 = React.useRef(0)
    local u51 = React.useRef(true)

    React.useEffect(
        function() -- Line: 108; upvalues: u51 (val)
            u51.current = true
            return function() -- Line: 110; upvalues: u51 (upval)
                u51.current = false
            end
        end,
        {}
    )

    local u61 = React.useCallback(
        function(a1, a2) -- Line: 114; upvalues: u47 (val), u43 (val); types: a1: string, a2: table?
            u47.current = u47.current + 1
            u43({title = a1, action = a2, shownCount = u47.current})
        end,
        {}
    )
    local v8 = React.useCallback(
        function() -- Line: 118; upvalues: u43 (val)
            u43(nil)
        end,
        {}
    )
    local useCallback_5 = React.useCallback
    local v9 = {
        u32,
        u61,
        u15.noMicAccess,
        u15.openSettings,
        u15.languageUnsupported,
        u15.failed,
    }
    local v10 = useCallback_5(
        function(a1)
            -- Line: 123
            -- upvalues: DictationErrorReason (upval), u15 (val), default (upval), SettingsRoute (upval), u61 (val)
            -- upvalues: u51 (val), u32 (val)
            if a1 ~= DictationErrorReason.PermissionDenied then
                if a1 == DictationErrorReason.LanguageUnsupported then
                    u32(u15.languageUnsupported, 5)
                    return
                end

                u32(u15.failed, 5)

                return
            end

            local noMicAccess = u15.noMicAccess
            local openSettings = u15.openSettings
            local success, err = pcall(function() -- Line: 129; upvalues: default (upval), SettingsRoute (upval)
                return default:supportsSwitchToSettingsApp(SettingsRoute.Microphone)
            end)

            if not success then
                u61(noMicAccess, nil)
                return
            end

            err:andThen(
                function(a1)
                    -- Line: 136
                    -- upvalues: u51 (upval), u61 (upval), noMicAccess (val), openSettings (val), default (upval)
                    -- upvalues: SettingsRoute (upval)
                    -- types: a1: boolean?
                    if not u51.current then
                        return
                    end

                    u61(
                        noMicAccess,
                        if a1 ~= true then
                            nil
                        else
                            {
                                text = openSettings,
                                onActivated = function() -- Line: 145; upvalues: default (upval), SettingsRoute (upval)
                                    (default:switchToSettingsApp(SettingsRoute.Microphone)):catch(function()
                                        -- Line: 146
                                    end)
                                end,
                            }
                    )
                end,
                function() -- Line: 151; upvalues: u51 (upval), u61 (upval), noMicAccess (val)
                    if u51.current then
                        u61(noMicAccess, nil)
                    end
                end
            )
        end,
        v9
    )
    local useCallback_6 = React.useCallback
    local v11 = {u32, u15.failed}
    local v12 = useCallback_6(
        function() -- Line: 171; upvalues: u32 (val), u15 (val)
            u32(u15.failed, 5)
        end,
        v11
    )
    local useCallback_7 = React.useCallback
    local v13 = {u61, u15.u13Notice}
    v9 = useCallback_7(
        function(a1)
            -- Line: 176
            -- upvalues: FFlagExpChatDictationU13PolicyToast (upval), dictationU13NoticeLatch (upval)
            -- upvalues: isLocalUserUnder13 (upval), dictationU13PolicyLatch (upval), u61 (val), u15 (val)
            -- types: a1: string
            if FFlagExpChatDictationU13PolicyToast
                and a1 == "granted"
                and not dictationU13NoticeLatch.hasShown()
                and isLocalUserUnder13() then
                dictationU13NoticeLatch.markShown()
                dictationU13PolicyLatch.markTold()
                u61(u15.u13Notice, nil)
            end
        end,
        v13
    )
    local useCallback_8 = React.useCallback
    local v14 = {u61, u15.u13Notice}
    v11 = useCallback_8(
        function()
            -- Line: 190
            -- upvalues: FFlagExpChatDictationU13PolicyToast (upval), isLocalUserUnder13 (upval)
            -- upvalues: dictationU13PolicyLatch (upval), u61 (val), u15 (val)
            if FFlagExpChatDictationU13PolicyToast
                and isLocalUserUnder13()
                and not dictationU13PolicyLatch.hasBeenTold() then
                dictationU13PolicyLatch.markTold()
                u61(u15.u13Notice, nil)
            end
        end,
        v14
    )
    local u104 = if not FFlagBuildExperienceComposerDictationRecordingRow then
        {current = false}
    else
        React.useRef(false)
    local onTextChanged = a1.onTextChanged
    local onSendRequested = a1.onSendRequested

    if not FFlagBuildExperienceComposerDictationRecordingRow then
        v1 = nil
    else
        local v15 = {onTextChanged, onSendRequested}
        v1 = React.useCallback(
            function(a1)
                -- Line: 214
                -- upvalues: onTextChanged (val), u104 (val), onSendRequested (val)
                -- types: a1: string
                onTextChanged(a1)

                if u104.current then
                    u104.current = false

                    if onSendRequested ~= nil then
                        onSendRequested()
                    end
                end
            end,
            v15
        )
    end

    local telemetry = a1.telemetry
    local u145, u146 = useChatComposerDictation({
        getText = a1.getText,
        onTextChanged = v1 or a1.onTextChanged,
        isDisabled = a1.isDisabled,
        onTranscript = a1.onTranscript,
        onEmptyTranscript = v12,
        onNoSpeech = v12,
        onError = v10,
        onPermissionResolved = v9,
        onRecordingStart = v11,
        telemetry = telemetry,
    })
    local textBoxRef = a1.textBoxRef
    local startDictation = u145.startDictation
    local v16 = {textBoxRef, startDictation, u26}
    local u159 = React.useCallback(
        function(a1) -- Line: 243; upvalues: textBoxRef (val), u26 (val), startDictation (val)
            if textBoxRef ~= nil and textBoxRef.current ~= nil then
                textBoxRef.current.releaseFocus()
            end

            u26()
            startDictation(a1)
        end,
        v16
    )
    local v17 = {u146, telemetry, u159}
    local v18 = React.useCallback(
        function(a1) -- Line: 251; upvalues: u146 (val), telemetry (val), u159 (val)
            if u146 then
                return
            end

            if telemetry ~= nil then
                telemetry.logMicTap("composer")
            end

            u159(a1)
        end,
        v17
    )
    local u171 = SignalsReact.useSignalState(u145.getDictationState)
    local onBusyChanged = a1.onBusyChanged
    local u177 = u146

    if not u177 then
        u177 = u171 ~= DictationState.Idle
    end

    local v19 = {u177, onBusyChanged}
    React.useEffect(
        function() -- Line: 266; upvalues: onBusyChanged (val), u177 (val)
            if onBusyChanged == nil then
                return nil
            end

            onBusyChanged(u177)

            return function() -- Line: 271; upvalues: onBusyChanged (upval)
                onBusyChanged(false)
            end
        end,
        v19
    )

    local u195 = FFlagBuildExperienceComposerDictationRecordingRow

    if u195 then
        u195 = true

        if u171 ~= DictationState.Recording then
            u195 = u171 == DictationState.Transcribing
        end
    end

    local onRecordingRowChanged = a1.onRecordingRowChanged

    if FFlagBuildExperienceComposerDictationRecordingRow then
        local useEffect_4 = React.useEffect
        local v20 = {u195, onRecordingRowChanged, u15.listening}

        useEffect_4(
            function() -- Line: 281; upvalues: onRecordingRowChanged (val), u195 (val), u15 (val)
                if onRecordingRowChanged == nil then
                    return nil
                end

                if not u195 then
                    onRecordingRowChanged(false)
                else
                    onRecordingRowChanged(true, u15.listening)
                end

                return function() -- Line: 290; upvalues: onRecordingRowChanged (upval)
                    onRecordingRowChanged(false)
                end
            end,
            v20
        )

        v20 = {u171}
        React.useEffect(
            function() -- Line: 295; upvalues: u171 (val), DictationState (upval), u104 (val)
                if u171 == DictationState.Idle and u104.current then
                    task.defer(function() -- Line: 300; upvalues: u104 (upval)
                        u104.current = false
                    end)
                end
            end,
            v20
        )
    end

    local stopDictation = u145.stopDictation
    local cancel = u145.cancel
    local getDictationState = u145.getDictationState

    if not FFlagBuildExperienceComposerDictationRecordingRow then
        v2 = nil
    else
        local v21 = {getDictationState, stopDictation}
        v2 = React.useCallback(
            function()
                -- Line: 310
                -- upvalues: u104 (val), getDictationState (val), DictationState (upval), stopDictation (val)
                u104.current = true

                if (getDictationState(false)) == DictationState.Recording then
                    stopDictation()
                end
            end,
            v21
        )
    end

    if not FFlagBuildExperienceComposerDictationRecordingRow then
        v3 = nil
    else
        local v22 = {cancel}
        v3 = React.useCallback(
            function() -- Line: 319; upvalues: u104 (val), cancel (val)
                u104.current = false
                cancel()
            end,
            v22
        )
    end

    local u252 = GetPlayButtonStore()
    local u256 = SignalsReact.useSignalState(u252.getIsDictationRequested)
    local isDisabled = a1.isDisabled
    local useEffect_6 = React.useEffect
    local v23 = {u256, isDisabled, u146, u252, u145.getDictationState, u159, telemetry}

    useEffect_6(
        function()
            -- Line: 331
            -- upvalues: u256 (val), u252 (val), isDisabled (val), u146 (val), u145 (val), DictationState (upval)
            -- upvalues: telemetry (val), u159 (val), Constants (upval)
            if not u256 then
                return
            end

            u252.setIsDictationRequested(false)

            if not isDisabled
                and not u146
                and (u145.getDictationState(false)) == DictationState.Idle
                and not u145.getIsMicInUseElsewhere(false) then
                if telemetry ~= nil then
                    telemetry.logMicTap("shell_mic")
                end

                u159(Constants.DictationMode.Standard)
            end
        end,
        v23
    )

    local v24 = u195 and a1.fillsRow == true
    local createElement = React.createElement
    local View = Foundation.View
    local v25 = {LayoutOrder = a1.LayoutOrder}
    v25.tag = {["size-full-0 auto-y"] = v24, ["auto-xy"] = not v24}
    local v26 = {
        Row = if not u195 then
            nil
        else
            React.createElement(
                ChatComposerDictationRow,
                {
                    audioDeviceInput = u145.audioDeviceInput,
                    isRecording = u171 == DictationState.Recording,
                    countdownSeconds = u145.bindings.countdownSeconds,
                    onCancel = v3,
                    onStop = stopDictation,
                    onSend = v2,
                    isSendDisabled = a1.isSendDisabled == true,
                    fillsWidth = v24,
                }
            ),
    }
    v26.Mic = if not u195 then
        React.createElement(
            Components.MicButton,
            {
                testId = "ChatComposer.Dictation",
                getDictationState = u145.getDictationState,
                getIsMicInUseElsewhere = u145.getIsMicInUseElsewhere,
                onStart = v18,
                onStop = u145.stopDictation,
                countdownProgress = u145.bindings.countdownProgress,
                isDictationEligible = not a1.isDisabled,
                size = Foundation.Enums.InputSize.Small,
            }
        )
    else
        nil

    if v5 == nil then
        v4 = nil
    else
        local createElement_4 = React.createElement
        local Fragment = React.Fragment
        local v27 = {}
        local v28 = ("Shown%*"):format(v5.shownCount)
        v27[v28] = (React.createElement(
            AutoDismissSnackbar,
            {
                autoDismissSeconds = 8,
                testId = "ChatComposer.Dictation.Snackbar",
                title = v5.title,
                action = v5.action,
                onClose = v8,
            }
        ))
        v4 = createElement_4(Fragment, nil, v27)
    end

    v26.Snackbar = v4

    return createElement(View, v25, v26)
end