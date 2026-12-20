-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.useDictationInputBar
-- Decompile time: 39.35 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local FFlagExpChatDictationExplicitFinish = require(ExpChat.Flags.FFlagExpChatDictationExplicitFinish)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useAsync = require(Parent.ReactUtils).useAsync
local SignalsReact = require(Parent.SignalsReact)
local SetUIBloxToast = require(Parent.NotificationModalsManager).SetUIBloxToast
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local LinkingProtocol = require(Parent.LinkingProtocol)
local default = LinkingProtocol.LinkingProtocol.default
local SettingsRoute = LinkingProtocol.Enums.SettingsRoute
local ExpChatShared = require(Parent.ExpChatShared)
local SharedFlags = require(Parent.SharedFlags)
local FFlagExpChatLongPressContinuousDictation = SharedFlags.FFlagExpChatLongPressContinuousDictation
local u46 = SharedFlags.FFlagExpChatContinuousDictation or FFlagExpChatLongPressContinuousDictation
local FFlagExpChatDictationVoiceTypingModeSetting = SharedFlags.FFlagExpChatDictationVoiceTypingModeSetting
local FFlagExpChatDictationContinuousSafetyReminder = SharedFlags.FFlagExpChatDictationContinuousSafetyReminder
local FFlagExpChatDictationStopOnSafetyIntervention = SharedFlags.FFlagExpChatDictationStopOnSafetyIntervention
local FFlagEnableRetryForLinkingProtocolFetch = SharedFlags.FFlagEnableRetryForLinkingProtocolFetch
local FIntLinkingProtocolFetchRetries = SharedFlags.FIntLinkingProtocolFetchRetries
local FIntLinkingProtocolFetchTimeoutMS = SharedFlags.FIntLinkingProtocolFetchTimeoutMS
local FFlagMessageComposerDictationNotices = SharedFlags.FFlagMessageComposerDictationNotices
local FFlagDictationTranscriptionFinished = SharedFlags.FFlagDictationTranscriptionFinished
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatDictationFTUX = require(ExpChat.Flags.FFlagExpChatDictationFTUX)
local FFlagExpChatDictationU13PolicyToast = require(ExpChat.Flags.FFlagExpChatDictationU13PolicyToast)
local FFlagExpChatDictationMicToastFix = SharedFlags.FFlagExpChatDictationMicToastFix
local FFlagExpChatDictationStopOnRateLimit = require(ExpChat.Flags.FFlagExpChatDictationStopOnRateLimit)
local u75 = game:DefineFastFlag("ExpChatDictationMicToastAnalytics", false)
local FFlagExpChatContinuousDictationIxpExposure = require(ExpChat.Flags.FFlagExpChatContinuousDictationIxpExposure)
local u85 = game:DefineFastString("ExpChatContinuousDictationIxpLayer", "UniverseChat.Dictation-Continuous-Follow-Ups")
local v1 = {
    "CoreScripts.TextChat.ChatWindow.TranscriptionNoMicAccessToastBody",
    "CoreScripts.TextChat.ChatWindow.TranscriptionNoMicAccessToastBodyAlternate",
}
local u96 = v1[game:DefineFastInt("ExpChatDictationNoMicAccessToastBodyKeyIndex", 1)]

if not u96 then
    u96 = v1[1]
end

local EngineFeature = FFlagExpChatDictationMicToastFix

if EngineFeature then
    EngineFeature = game:GetEngineFeature("LinkingResumeOnDataModelThread")
end

local Localization = require(ExpChat.Localization)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local GetDictationModeSettingStore = require(ExpChat.Stores.GetDictationModeSettingStore)
local experienceChatInterventionShownSignal = require(Parent.InterventionShared.experienceChatInterventionShownSignal)
local Parent_2 = require(script.Parent)
local DictationMode = require(script.Parent.DictationMode)
local DictationAnalytics = require(script.Parent.DictationAnalytics)
local DictationRateLimit = require(script.Parent.DictationRateLimit)
local useDictationFTUX = require(script.Parent.useDictationFTUX)
local useDictationTelemetry = require(script.Parent.useDictationTelemetry)
local useTranscribedSamples = require(script.Parent.useTranscribedSamples)
local useDictationEligibility = require(script.Parent.useDictationEligibility)
local useIsLocalUserUnder13 = require(script.Parent.useIsLocalUserUnder13)
local useLongPress = require(script.Parent.Parent.useLongPress)
local U13PolicyToastStorage = require(Parent.ExpChatShared.U13PolicyToastStorage)
local DictationSafetyReminder = require(script.Parent.DictationSafetyReminder)
local PermissionStatus = (require(script.Parent.requestMicPermission)).PermissionStatus
local DictationState = Parent_2.DictationState
local DictationErrorReason = Parent_2.DictationErrorReason
local useDictation = Parent_2.useDictation

local function getTapDictationMode()
    -- Line: 115
    -- upvalues: FFlagExpChatLongPressContinuousDictation (val), DictationMode (val), u46 (val)
    if FFlagExpChatLongPressContinuousDictation then
        return DictationMode.Standard
    end

    if u46 then
        return DictationMode.Continuous
    end

    return DictationMode.Standard
end

local function getLongPressDictationMode()
    -- Line: 125
    -- upvalues: FFlagExpChatDictationVoiceTypingModeSetting (val), FFlagExpChatLongPressContinuousDictation (val)
    -- upvalues: DictationMode (val)
    if FFlagExpChatDictationVoiceTypingModeSetting then
        return nil
    end

    if FFlagExpChatLongPressContinuousDictation then
        return DictationMode.Continuous
    end

    return nil
end

local function getSystemMessageChannelName(a1, a2)
    -- Line: 136
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val)
    -- types: a1: userdata?, a2: boolean?
    if GetFFlagTextChatEnableUniverseChatTabs() and a2 then
        return "RBXGlobal"
    end

    if a1 then
        return a1.Name
    end

    return "RBXGeneral"
end

return function(a1)
    -- Line: 188
    -- upvalues: Foundation (val), React (val), FFlagExpChatDictationFTUX (val), useDictationTelemetry (val), u75 (val)
    -- upvalues: useDictationEligibility (val), useIsLocalUserUnder13 (val), FFlagMessageComposerDictationNotices (val)
    -- upvalues: U13PolicyToastStorage (val), useAsync (val), EngineFeature (val)
    -- upvalues: FFlagEnableRetryForLinkingProtocolFetch (val), FIntLinkingProtocolFetchRetries (val), default (val)
    -- upvalues: SettingsRoute (val), FIntLinkingProtocolFetchTimeoutMS (val), Localization (val), u96 (val)
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), GetMessagesStore (val), DictationErrorReason (val)
    -- upvalues: DictationAnalytics (val), SetUIBloxToast (val), FFlagDictationTranscriptionFinished (val)
    -- upvalues: useTranscribedSamples (val), DictationMode (val), FFlagExpChatDictationContinuousSafetyReminder (val)
    -- upvalues: DictationSafetyReminder (val), FFlagExpChatDictationU13PolicyToast (val), PermissionStatus (val)
    -- upvalues: useDictation (val), SignalsReact (val), DictationState (val)
    -- upvalues: FFlagExpChatContinuousDictationIxpExposure (val), IXPServiceWrapper (val), u85 (val)
    -- upvalues: FFlagExpChatDictationStopOnSafetyIntervention (val), experienceChatInterventionShownSignal (val)
    -- upvalues: FFlagExpChatDictationExplicitFinish (val), FFlagExpChatDictationStopOnRateLimit (val)
    -- upvalues: DictationRateLimit (val), FFlagExpChatLongPressContinuousDictation (val), u46 (val)
    -- upvalues: FFlagExpChatDictationVoiceTypingModeSetting (val), GetDictationModeSettingStore (val)
    -- upvalues: useDictationFTUX (val), useLongPress (val)
    -- types: a1: table
    local u56, v1
    local v2 = Foundation.Hooks.useTokens()
    local v3 = Foundation.Hooks.useCursor({
        radius = UDim.new(0, v2.Radius.Circle),
        offset = v2.Size.Size_150,
        borderWidth = v2.Stroke.Thicker,
    })
    local u22 = React.useRef(false)
    local v4 = React.useRef(nil)
    local u32 = if not FFlagExpChatDictationFTUX then nil else React.useRef(nil)
    local u38 = if not FFlagExpChatDictationFTUX then nil else React.useRef(false)
    local u40 = useDictationTelemetry()
    local u46_2 = if not u75 then nil else React.useRef(nil)

    if not u75 then
        u56 = nil
    else
        local useCallback = React.useCallback
        local v5 = {u40.logMicToastActivated}
        u56 = useCallback(
            function() -- Line: 208; upvalues: u40 (val), u46_2 (val)
                u40.logMicToastActivated(u46_2.current, false)
            end,
            v5
        )
    end

    local v6 = useDictationEligibility()
    local u60 = useIsLocalUserUnder13()
    local u70 = React.useRef(not FFlagMessageComposerDictationNotices and U13PolicyToastStorage.hasBeenShown())
    local u74 = useAsync(
        function()
            -- Line: 218
            -- upvalues: EngineFeature (upval), FFlagEnableRetryForLinkingProtocolFetch (upval)
            -- upvalues: FIntLinkingProtocolFetchRetries (upval), default (upval), SettingsRoute (upval)
            -- upvalues: FIntLinkingProtocolFetchTimeoutMS (upval)
            local v1

            if not EngineFeature then
                return false
            end

            if not FFlagEnableRetryForLinkingProtocolFetch then
                local v2, v3 = default:supportsSwitchToSettingsApp(SettingsRoute.Microphone):await()
                return v2 and v3 == true
            end

            local u34 = false
            local u25 = nil
            local v4 = FIntLinkingProtocolFetchRetries

            for i = 0, v4 do
                v1 = task.spawn(function()
                    -- Line: 226
                    -- upvalues: u34 (ref), u25 (ref), default (upval), SettingsRoute (upval)
                    local v1, v2 = default:supportsSwitchToSettingsApp(SettingsRoute.Microphone):await()
                    u34 = v1
                    u25 = v2
                end)
                task.wait(FIntLinkingProtocolFetchTimeoutMS / 1000)

                if coroutine.status(v1) ~= "dead" then
                    task.cancel(v1)
                end

                if u25 ~= nil then
                    break
                end
            end

            return u34 and u25 == true
        end,
        {}
    )
    local v7 = Localization.useLocalization({
        transcriptionFailedText = "CoreScripts.TextChat.ChatWindow.TranscriptionFailed",
        transcriptionLanguageUnsupportedText = "CoreScripts.TextChat.ChatWindow.TranscriptionLanguageUnsupported",
        noMicAccessToastHeader = "CoreScripts.TextChat.ChatWindow.TranscriptionNoMicAccessToastHeader",
        u13PolicyToastHeader = "CoreScripts.TextChat.ChatWindow.DictationU13PolicyToastHeader",
        u13PolicyToastBody = "CoreScripts.TextChat.ChatWindow.DictationU13PolicyToastBody",
        u13MicAccessToastHeader = "CoreScripts.TextChat.ChatWindow.TranscriptionU13MicAccessToastHeader",
        u13MicAccessToastBody = "CoreScripts.TextChat.ChatWindow.TranscriptionU13MicAccessToastBody",
        noMicAccessToastBody = u96,
    })
    local transcriptionFailedText = if not v7.transcriptionFailedText then
        "Sorry did not get that! Try to speak again."
    else
        if v7.transcriptionFailedText == "" then
            "Sorry did not get that! Try to speak again."
        else
            v7.transcriptionFailedText
    local transcriptionLanguageUnsupportedText = if not v7.transcriptionLanguageUnsupportedText then
        "Sorry, that language isn't supported yet."
    else
        if v7.transcriptionLanguageUnsupportedText == "" then
            "Sorry, that language isn't supported yet."
        else
            v7.transcriptionLanguageUnsupportedText
    local noMicAccessToastHeader = if not v7.noMicAccessToastHeader then
        "Microphone access needed"
    else
        if v7.noMicAccessToastHeader == "" then
            "Microphone access needed"
        else
            v7.noMicAccessToastHeader
    local noMicAccessToastBody = if not v7.noMicAccessToastBody then
        "Enable microphone access in your device settings to use voice input."
    else
        if v7.noMicAccessToastBody == "" then
            "Enable microphone access in your device settings to use voice input."
        else
            v7.noMicAccessToastBody
    local u13PolicyToastHeader = if not v7.u13PolicyToastHeader then
        "You've enabled voice to text chat"
    else
        if v7.u13PolicyToastHeader == "" then
            "You've enabled voice to text chat"
        else
            v7.u13PolicyToastHeader
    local u13PolicyToastBody = if not v7.u13PolicyToastBody then
        "To send messages with your voice, we'll process your audio and delete it right away, per our privacy policy."
    else
        if v7.u13PolicyToastBody == "" then
            "To send messages with your voice, we'll process your audio and delete it right away, per our privacy policy."
        else
            v7.u13PolicyToastBody
    local u13MicAccessToastHeader = if not v7.u13MicAccessToastHeader then
        "Microphone enabled"
    else
        if v7.u13MicAccessToastHeader == "" then "Microphone enabled" else v7.u13MicAccessToastHeader
    local u13MicAccessToastBody = if not v7.u13MicAccessToastBody then
        "Your voice is converted to text and never shared with other players."
    else
        if v7.u13MicAccessToastBody == "" then
            "Your voice is converted to text and never shared with other players."
        else
            v7.u13MicAccessToastBody
    local useCallback_2 = React.useCallback
    local v8 = {
        a1.setInputText,
        a1.customTextBoxRef,
        a1.textBoxRef,
        a1.chatInputBarSettings.TextBox,
    }
    local u156 = useCallback_2(
        function(a1_2) -- Line: 296; upvalues: a1 (val); types: a1_2: string
            local current = if not a1.customTextBoxRef.current then
                a1.textBoxRef.current
            else
                a1.customTextBoxRef.current

            if current == nil then
                return false
            end

            current.Text = a1_2
            a1.setInputText(a1_2)

            return true
        end,
        v8
    )
    local useCallback_3 = React.useCallback
    local v9 = {a1.targetTextChannel, a1.isGlobalChatTabActive}
    local u163 = useCallback_3(
        function(a1_2)
            -- Line: 320
            -- upvalues: a1 (val), GetFFlagTextChatEnableUniverseChatTabs (upval), GetMessagesStore (upval)
            -- types: a1_2: string
            local targetTextChannel = a1.targetTextChannel
            local isGlobalChatTabActive = a1.isGlobalChatTabActive
            local Name = if not GetFFlagTextChatEnableUniverseChatTabs() then
                if not targetTextChannel then "RBXGeneral" else targetTextChannel.Name
            else
                if not isGlobalChatTabActive then
                    if not targetTextChannel then "RBXGeneral" else targetTextChannel.Name
                else
                    "RBXGlobal"

            GetMessagesStore(false).addSystemMessage(a1_2, Name, "Roblox.Dictation.Error", nil, true)
        end,
        v9
    )
    local useCallback_4 = React.useCallback
    local v10 = {}
    local logTranscriptionFailed = u40.logTranscriptionFailed
    local v11 = if not u75 then
        {}
    else
        {
            u40.logMicToastShown,
            u40.logMicToastActivated,
            u40.logMicToastDismissed,
            u56,
        }
    v10[1] = u163
    v10[2] = transcriptionFailedText
    v10[3] = transcriptionLanguageUnsupportedText
    v10[4] = noMicAccessToastHeader
    v10[5] = noMicAccessToastBody
    v10[6] = u74
    v10[7] = logTranscriptionFailed
    v10[8] = table.unpack(v11)
    v8 = useCallback_4(
        function(a1, a2, a3)
            -- Line: 332
            -- upvalues: u22 (val), DictationErrorReason (upval), noMicAccessToastHeader (val)
            -- upvalues: noMicAccessToastBody (val), EngineFeature (upval), u74 (val), default (upval)
            -- upvalues: SettingsRoute (upval), u75 (upval), u46_2 (val), u40 (val), u56 (val)
            -- upvalues: DictationAnalytics (upval), SetUIBloxToast (upval), FFlagDictationTranscriptionFinished (upval)
            -- upvalues: u163 (val), transcriptionLanguageUnsupportedText (val), transcriptionFailedText (val)
            -- types: a3: string?
            u22.current = false

            if a2 ~= DictationErrorReason.PermissionDenied then
                if not FFlagDictationTranscriptionFinished then
                    u40.logTranscriptionFailed(a1)
                else
                    u40.logTranscriptionFailed(a1, a3)
                end

                if a2 == DictationErrorReason.LanguageUnsupported then
                    u163(transcriptionLanguageUnsupportedText)
                    return
                end

                u163(transcriptionFailedText)

                return
            end

            local v1 = {toastTitle = noMicAccessToastHeader, toastSubtitle = noMicAccessToastBody}
            v1.sequenceNumber = if not EngineFeature then nil else DateTime.now().UnixTimestamp
            v1.onActivated = if not EngineFeature then
                nil
            else
                if u74.status ~= "ok" then
                    nil
                else
                    if not u74.value then
                        nil
                    else
                        function() -- Line: 347; upvalues: default (upval), SettingsRoute (upval)
                            default:switchToSettingsApp(SettingsRoute.Microphone)
                        end

            if u75 then
                local onActivated = v1.onActivated
                u46_2.current = a1

                if not onActivated then
                    v1.onActivated = u56
                else
                    function v1.onActivated() -- Line: 356; upvalues: u40 (upval), a1 (val), onActivated (val)
                        u40.logMicToastActivated(a1, true)
                        onActivated()
                    end
                end

                function v1.onAppeared() -- Line: 365; upvalues: u40 (upval), a1 (val), onActivated (val)
                    u40.logMicToastShown(a1, onActivated ~= nil)
                end

                local u39 = false

                function v1.onTouchSwipeUp()
                    -- Line: 371
                    -- upvalues: u39 (ref), u40 (upval), a1 (val), DictationAnalytics (upval)
                    if u39 then
                        return
                    end

                    u39 = true
                    u40.logMicToastDismissed(a1, DictationAnalytics.DismissReasons.UserInteraction)
                end
            end

            SetUIBloxToast(v1)
        end,
        v10
    )
    local u336 = useTranscribedSamples()
    local u340 = React.useRef(nil)
    local v12 = React.useCallback(
        function(a1, a2) -- Line: 421; upvalues: u340 (val); types: a1: number, a2: number
            u340.current = a1
        end,
        {}
    )
    local useCallback_6 = React.useCallback
    local v13 = {u336, u40.logSpeechStarted}
    local v14 = useCallback_6(
        function(a1) -- Line: 425; upvalues: DictationMode (upval), u340 (val), u336 (val), u40 (val)
            if a1 ~= DictationMode.Continuous then
                return
            end

            if u340.current ~= nil then
                u336.begin(u340.current)
            end

            u40.logSpeechStarted()
        end,
        v13
    )
    local useCallback_7 = React.useCallback
    local v15 = {
        u156,
        a1.onSendRecordingTap,
        a1.onTranscriptionStaged,
        u336,
        u40.logTranscription,
    }
    local v16 = useCallback_7(
        function(a1_2, a2)
            -- Line: 438
            -- upvalues: DictationMode (upval), u340 (val), u336 (val), u156 (val), u40 (val)
            -- upvalues: FFlagExpChatDictationContinuousSafetyReminder (upval), DictationSafetyReminder (upval)
            -- upvalues: a1 (val), DictationAnalytics (upval), u22 (val)
            -- types: a1_2: string
            local v1

            if a2 == DictationMode.Continuous then
                if u340.current ~= nil then
                    u336.commit(u340.current)
                end

                v1 = u156(a1_2)
                u40.logTranscription(a1_2, a2, v1)

                if v1 then
                    if FFlagExpChatDictationContinuousSafetyReminder then
                        DictationSafetyReminder.trackContinuousSend(a1_2)
                    end

                    a1.onSendRecordingTap({
                        mode = DictationAnalytics.Modes.Continuous,
                        outcome = DictationAnalytics.Outcomes.Full,
                        textStt = a1_2,
                        textSent = a1_2,
                    })
                end

                return
            end

            if not u22.current and a1.onTranscriptionStaged ~= nil then
                a1.onTranscriptionStaged(a1_2, DictationAnalytics.Modes.Standard)
            end

            v1 = u156(a1_2)
            u40.logTranscription(a1_2, a2, v1)

            if v1 and u22.current then
                u22.current = false
                a1.onSendRecordingTap({
                    mode = DictationAnalytics.Modes.Standard,
                    outcome = DictationAnalytics.Outcomes.Full,
                    textStt = a1_2,
                    textSent = a1_2,
                })
            end
        end,
        v15
    )
    local useCallback_8 = React.useCallback
    local v17 = {u60, a1.onDictationActivityChanged, u336, u13PolicyToastBody, u13PolicyToastHeader}
    v13 = useCallback_8(
        function(a1_2)
            -- Line: 489
            -- upvalues: FFlagExpChatDictationFTUX (upval), u32 (val), u38 (val)
            -- upvalues: FFlagExpChatDictationU13PolicyToast (upval), u60 (val), u70 (val)
            -- upvalues: FFlagMessageComposerDictationNotices (upval), U13PolicyToastStorage (upval)
            -- upvalues: SetUIBloxToast (upval), u13PolicyToastHeader (val), u13PolicyToastBody (val), u340 (val)
            -- upvalues: u336 (val), a1 (val)
            -- types: a1_2: boolean
            if not a1_2 then
                u340.current = nil
                u336.reset()
            else
                if FFlagExpChatDictationFTUX and u32.current and u38.current then
                    u38.current = false
                    u32.current.markUsed()
                end

                if FFlagExpChatDictationU13PolicyToast and u60 and not u70.current then
                    u70.current = true

                    if not FFlagMessageComposerDictationNotices
                        or not U13PolicyToastStorage.hasBeenShown() then
                        U13PolicyToastStorage.markShown()

                        SetUIBloxToast({
                            duration = 5,
                            toastTitle = u13PolicyToastHeader,
                            toastSubtitle = u13PolicyToastBody,
                            onActivated = function() -- Line: 508
                            end,
                        })
                    end
                end
            end

            local onDictationActivityChanged = a1.onDictationActivityChanged

            if onDictationActivityChanged ~= nil then
                onDictationActivityChanged(a1_2)
            end
        end,
        v17
    )
    local u472 = React.useRef(false)
    local useCallback_9 = React.useCallback
    local v18 = {u40.logPermissionResolved, u60, u13MicAccessToastHeader, u13MicAccessToastBody}
    local u493 = useDictation({
        onTranscription = v16,
        onSpeechStarted = v14,
        onActivityChanged = v13,
        onStateChanged = a1.onDictationStateChanged,
        onPermissionResolved = useCallback_9(
            function(a1, a2)
                -- Line: 536
                -- upvalues: u40 (val), FFlagExpChatDictationU13PolicyToast (upval), PermissionStatus (upval)
                -- upvalues: u472 (val), u60 (val), u70 (val), SetUIBloxToast (upval), u13MicAccessToastHeader (val)
                -- upvalues: u13MicAccessToastBody (val)
                u40.logPermissionResolved(a2, a1)

                if FFlagExpChatDictationU13PolicyToast
                    and a1 == PermissionStatus.Granted
                    and not u472.current
                    and u60 then
                    u472.current = true
                    u70.current = true

                    SetUIBloxToast({toastTitle = u13MicAccessToastHeader, toastSubtitle = u13MicAccessToastBody})
                end
            end,
            v18
        ),
        onRecordingStart = u40.logRecordingStart,
        onRecordingStop = u40.logRecordingStop,
        onError = v8,
    })
    v18 = SignalsReact.useSignalState(u493.getDictationState)
    v11 = v18 == DictationState.Recording
    local v19 = v18 == DictationState.Transcribing
    local v20 = v18 == DictationState.Listening
    local startDictation = u493.startDictation

    if FFlagExpChatContinuousDictationIxpExposure then
        local u517 = startDictation
        v1 = {u517}
        startDictation = React.useCallback(
            function(a1)
                -- Line: 589
                -- upvalues: DictationMode (upval), IXPServiceWrapper (upval), u85 (upval), u517 (val)
                if a1 == DictationMode.Continuous then
                    IXPServiceWrapper:LogFlagLinkedUserLayerExposure(u85)
                end

                u517(a1)
            end,
            v1
        )
    end

    local stopDictation = u493.stopDictation

    if FFlagExpChatDictationStopOnSafetyIntervention then
        local useEffect = React.useEffect
        v1 = {u493.getDictationState, stopDictation}

        useEffect(
            function()
                -- Line: 600
                -- upvalues: experienceChatInterventionShownSignal (upval), FFlagExpChatDictationExplicitFinish (upval)
                -- upvalues: u493 (val), DictationState (upval), stopDictation (val), DictationAnalytics (upval)
                local u4 = experienceChatInterventionShownSignal:connect(function()
                    -- Line: 601
                    -- upvalues: FFlagExpChatDictationExplicitFinish (upval), u493 (upval), DictationState (upval)
                    -- upvalues: stopDictation (upval), DictationAnalytics (upval)
                    if FFlagExpChatDictationExplicitFinish
                        or (u493.getDictationState(false)) == DictationState.Listening then
                        stopDictation(DictationAnalytics.TriggerTypes.SafetyIntervention)
                    end
                end)
                return function() -- Line: 609; upvalues: u4 (val)
                    u4:disconnect()
                end
            end,
            v1
        )
    end

    if FFlagExpChatDictationStopOnRateLimit then
        local useEffect_2 = React.useEffect
        v1 = {u493.getDictationState, stopDictation}

        useEffect_2(
            function()
                -- Line: 617
                -- upvalues: DictationRateLimit (upval), u493 (val), DictationState (upval), stopDictation (val)
                -- upvalues: DictationAnalytics (upval)
                local u5 = DictationRateLimit.stopRequested:connect(function()
                    -- Line: 618
                    -- upvalues: u493 (upval), DictationState (upval), stopDictation (upval), DictationAnalytics (upval)
                    if (u493.getDictationState(false)) == DictationState.Listening then
                        stopDictation(DictationAnalytics.TriggerTypes.RateLimited)
                    end
                end)
                return function() -- Line: 623; upvalues: u5 (val)
                    u5:disconnect()
                end
            end,
            v1
        )
    end

    local Standard = if not FFlagExpChatLongPressContinuousDictation then
        if not u46 then DictationMode.Standard else DictationMode.Continuous
    else
        DictationMode.Standard

    if FFlagExpChatDictationVoiceTypingModeSetting then
        Standard = SignalsReact.useSignalState(GetDictationModeSettingStore(false).getMode)
    end

    local Continuous = if not FFlagExpChatDictationVoiceTypingModeSetting then
        if not FFlagExpChatLongPressContinuousDictation then nil else DictationMode.Continuous
    else
        nil
    local u631 = if not FFlagExpChatDictationFTUX
        or not FFlagExpChatLongPressContinuousDictation or FFlagExpChatDictationVoiceTypingModeSetting then
        nil
    else
        useDictationFTUX({
            isEligible = v6,
            isComposing = a1.inputText ~= "",
            isActive = v18 ~= DictationState.Idle,
        })

    if u32 then
        u32.current = u631
    end

    local useCallback_11 = React.useCallback
    local v21 = {
        Standard,
        startDictation,
        stopDictation,
        u631,
        u493.getDictationState,
        u38,
        u40.logMicClick,
    }
    local v22 = useCallback_11(
        function()
            -- Line: 655
            -- upvalues: u493 (val), DictationState (upval), u22 (val), stopDictation (val), u40 (val), Standard (ref)
            -- upvalues: DictationAnalytics (upval), FFlagExpChatDictationFTUX (upval), u631 (val), u38 (val)
            -- upvalues: startDictation (ref)
            if (u493.getDictationState(false)) == DictationState.Recording then
                u22.current = true
                stopDictation()

                return
            end

            u22.current = false
            u40.logMicClick(Standard, DictationAnalytics.EntryPoints.Tap)

            if not FFlagExpChatDictationFTUX or not u631 then
                if u38 then
                    u38.current = true
                end
            elseif u631.shouldShow then
                u631.dismiss()
            elseif u38 then
                u38.current = true
            end

            startDictation(Standard)
        end,
        v21
    )
    local useCallback_12 = React.useCallback
    local v23 = {u493.getDictationState, startDictation, u631, u40.logMicClick}
    local v24 = useCallback_12(
        function()
            -- Line: 692
            -- upvalues: u493 (val), DictationState (upval), u40 (val), DictationMode (upval)
            -- upvalues: DictationAnalytics (upval), FFlagExpChatDictationFTUX (upval), u631 (val), startDictation (ref)
            if (u493.getDictationState(false)) == DictationState.Idle then
                u40.logMicClick(DictationMode.Continuous, DictationAnalytics.EntryPoints.LongPress)

                if FFlagExpChatDictationFTUX and u631 and u631.shouldShow then
                    u631.dismiss()
                end

                startDictation(DictationMode.Continuous)
            end
        end,
        v23
    )

    return {
        state = v18,
        isRecording = v11,
        isTranscribing = v19,
        isListening = v20,
        isDictationEligible = v6,
        dictation = u493,
        onMicTap = v22,
        micGestureHandlers = useLongPress({
            onLongPress = if Continuous ~= DictationMode.Continuous then nil else v24,
            onTap = v22,
        }),
        micCursor = v3,
        ftux = u631,
        micButtonSlotRef = v4,
        onWaveformSample = v12,
        transcribedSamplesBinding = u336.binding,
        chatInputBarSettings = a1.chatInputBarSettings,
        customTextBoxRef = a1.customTextBoxRef,
        textBoxRef = a1.textBoxRef,
    }
end