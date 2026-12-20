-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Voice.useVoiceEditorViewModel
-- Decompile time: 39.96 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local UserInputService = game:GetService("UserInputService")
local useCallback = React.useCallback
local useEffect = React.useEffect
local useLayoutEffect = React.useLayoutEffect
local useLocalization = Localization.Hooks.useLocalization
local useMemo = React.useMemo
local useState = React.useState
local useSignalState = SignalsReact.useSignalState
local useTokens = Foundation.Hooks.useTokens

require(script.Parent.VoiceEditorView)

local useVoiceSelector = require(script.Parent.useVoiceSelector)
local useComposerParentTextPadding = require(MomentsCreation.Hooks.useComposerParentTextPadding)
local useOnScreenKeyboardHeight = require(MomentsCreation.Hooks.useOnScreenKeyboardHeight)
local useTtsStartTimeDrag = require(MomentsCreation.Hooks.useTtsStartTimeDrag)
local clampTtsStartTime = require(MomentsCreation.Utils.clampTtsStartTime)
local computeVoiceButtonState = require(MomentsCreation.Utils.computeVoiceButtonState)
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local measureTextLineCount = require(MomentsCreation.Utils.measureTextLineCount)
local voiceCatalog = require(MomentsCreation.Components.Voice.voiceCatalog)
local EventNames = MomentsCommon.Analytics.EventNames
local GetFIntMomentsTTSComposerMaxLines = require(MomentsCreation.Flags.GetFIntMomentsTTSComposerMaxLines)
local GetFIntMomentsTTSComposerMinLines = require(MomentsCreation.Flags.GetFIntMomentsTTSComposerMinLines)
local GetFIntMomentsTTSDefaultVoiceId = require(MomentsCreation.Flags.GetFIntMomentsTTSDefaultVoiceId)
local GetFIntMomentsTTSMaxCharacters = require(MomentsCreation.Flags.GetFIntMomentsTTSMaxCharacters)
local GetFFlagMomentsTTSStartTimePositioning = require(MomentsCreation.Flags.GetFFlagMomentsTTSStartTimePositioning)
local FFlagMomentsTTSStartTimeScrubberFollow = require(MomentsCreation.Flags.FFlagMomentsTTSStartTimeScrubberFollow)
local FFlagMomentsTTSComposerCaretAlignment = require(MomentsCreation.Flags.FFlagMomentsTTSComposerCaretAlignment)
local FFlagMomentsTTSVoiceSelector = require(MomentsCreation.Flags.FFlagMomentsTTSVoiceSelector)
local FFlagMomentsTTSComposerUncontrolledInput = require(MomentsCreation.Flags.FFlagMomentsTTSComposerUncontrolledInput)
local FFlagMomentsTTSTooManyDigitsError = require(MomentsCreation.Flags.FFlagMomentsTTSTooManyDigitsError)
local DialogType = require(MomentsCreation.Enums.DialogType)

require(MomentsCreation.Types.CreationFlowTypes)

local u137 = GetFIntMomentsTTSDefaultVoiceId()
local u139 = GetFIntMomentsTTSComposerMinLines()
local u141 = GetFIntMomentsTTSComposerMaxLines()
local BuilderSans = Enum.Font.BuilderSans
local u143 = {
    ["‘"] = "'",
    ["’"] = "'",
    ["“"] = "\"",
    ["”"] = "\"",
    ["–"] = "-",
    ["—"] = "-",
}

local function trimWhitespace(a1) -- Line: 91; types: a1: string
    return (a1:gsub("^%s*(.-)%s*$", "%1"))
end

local function isPointWithin(a1, a2, a3) -- Line: 96; types: a1: userdata?, a2: number, a3: number
    if a1 == nil then
        return false
    end

    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false

    if AbsolutePosition.X <= a2 then
        v1 = false

        if a2 <= AbsolutePosition.X + AbsoluteSize.X then
            v1 = false

            if AbsolutePosition.Y <= a3 then
                v1 = a3 <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v1
end

return function(a1)
    -- Line: 105
    -- upvalues: GetFIntMomentsTTSMaxCharacters (val), FFlagMomentsTTSTooManyDigitsError (val), useLocalization (val)
    -- upvalues: useOnScreenKeyboardHeight (val), useState (val), UserInputService (val), useEffect (val)
    -- upvalues: useComposerParentTextPadding (val), FFlagMomentsTTSComposerCaretAlignment (val), useTokens (val)
    -- upvalues: u137 (val), FFlagMomentsTTSVoiceSelector (val), useSignalState (val), voiceCatalog (val)
    -- upvalues: FFlagMomentsTTSComposerUncontrolledInput (val), React (val)
    -- upvalues: GetFFlagMomentsTTSStartTimePositioning (val), Signals (val), clampTtsStartTime (val)
    -- upvalues: fireAnalyticsEvent (val), EventNames (val), makeCreationEventFields (val), DialogType (val)
    -- upvalues: useCallback (val), u143 (val), useLayoutEffect (val), useMemo (val), measureTextLineCount (val)
    -- upvalues: BuilderSans (val), u141 (val), u139 (val), computeVoiceButtonState (val), useVoiceSelector (val)
    -- upvalues: FFlagMomentsTTSStartTimeScrubberFollow (val), useTtsStartTimeDrag (val)
    -- types: a1: table
    local u634, v1
    local controller = a1.controller
    local v2 = GetFIntMomentsTTSMaxCharacters()
    local playback = controller.preview.playback
    local ttsAudio = controller.ttsAudio

    assert(ttsAudio ~= nil, "VoiceEditor requires controller.ttsAudio")

    local v3 = {
        createText = "Feature.Moments.Action.CreateVoiceover",
        saveText = "Feature.Moments.Action.SaveVoiceover",
        helperDefault = "Feature.Moments.Label.VoiceHelperDefault",
        overLimit = "Feature.Moments.Label.ExceedsCharacterLimit",
        generating = "Feature.Moments.Label.VoiceGenerating",
        moderationError = "Feature.Moments.Label.VoiceModerationError",
        limitError = "Feature.Moments.Label.VoiceLimitReachedBody",
        timeoutError = "Feature.Moments.Label.VoiceTimeoutBody",
        failureError = "Feature.Moments.Label.VoiceGenerationFailedBody",
        placeholderText = {"Feature.Moments.Label.VoicePlaceholder", maxCount = v2},
    }

    if FFlagMomentsTTSTooManyDigitsError then
        v3.tooManyDigitsError = "Feature.Moments.Label.VoiceTooManyNumbersError"
    end

    local v4 = useLocalization(v3)
    local u23 = {
        moderated = v4.moderationError,
        quotaExceeded = v4.limitError,
        timeout = v4.timeoutError,
        tooManyDigits = v4.tooManyDigitsError,
        failure = v4.failureError,
    }
    local failureError = v4.failureError
    local u34 = 0 < useOnScreenKeyboardHeight()
    local v5, u44 = useState(UserInputService.PreferredInput == Enum.PreferredInput.Touch)

    useEffect(
        function() -- Line: 150; upvalues: UserInputService (upval), u44 (val)
            local u8 = (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
                -- Line: 151
                -- upvalues: u44 (upval), UserInputService (upval)
                u44(UserInputService.PreferredInput == Enum.PreferredInput.Touch)
            end)
            return function() -- Line: 154; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    local v6 = useComposerParentTextPadding(FFlagMomentsTTSComposerCaretAlignment and v5)
    local v7 = useTokens()
    local u57, u58 = useState("")
    local setSelectedVoiceId = controller.setSelectedVoiceId
    local v8 = u137

    if FFlagMomentsTTSVoiceSelector then
        v8 = useSignalState(controller.getSelectedVoiceId) or u137
    end

    local u73 = v8
    local v9 = voiceCatalog.getVoiceById(u73)
    local v10 = nil
    local u88 = nil
    local u93 = nil

    if FFlagMomentsTTSComposerUncontrolledInput then
        local v11, v12 = React.useBinding("")
        v10 = v11
        u88 = v12
        u93 = React.useRef("")
    end

    local u96, u97 = useState(0)
    local u101 = React.useRef(nil)
    local u105 = React.useRef(false)
    local u109 = React.useRef(nil)
    local u112, u113 = useState(0)
    local u117 = React.useRef(nil)
    local u121 = React.useRef(nil)
    local u128 = nil

    if FFlagMomentsTTSVoiceSelector then
        u128 = React.useRef(nil)
    end

    local u132 = React.useRef(false)
    local v13, u136 = useState(false)
    local v14, u140 = useState(false)
    local v15, u144 = useState("")
    local u148 = React.useRef("")
    local v16, u152 = useState(0)
    local v17, u156 = useState(0)
    local v18 = u137
    local u165 = nil

    if FFlagMomentsTTSVoiceSelector then
        local v19, v20 = useState(u137)
        v18 = v19
        u165 = v20
    end

    local u169 = if not GetFFlagMomentsTTSStartTimePositioning then 0 else v16
    local u173 = React.useRef(false)
    local u177 = React.useRef(false)
    local u181 = React.useRef(nil)
    local u185 = React.useRef(0)
    local u198 = useSignalState(ttsAudio.getState)
    local v21 = useSignalState(ttsAudio.getErrorReason)
    local u204 = useSignalState(ttsAudio.getTimeLength)
    local v22 = useSignalState(ttsAudio.getWaveform)
    local u211 = React.useRef(false)
    local u222, u223 = useState(controller.getActiveSession(false))
    local v23 = {controller}

    useEffect(
        function() -- Line: 242; upvalues: Signals (upval), u223 (val), controller (val)
            return Signals.createEffect(function(a1) -- Line: 243; upvalues: u223 (upval), controller (upval)
                u223(controller.getActiveSession(a1))
            end)
        end,
        v23
    )

    v23 = {u222, playback, setSelectedVoiceId}
    useEffect(
        function()
            -- Line: 248
            -- upvalues: u211 (val), u222 (val), u58 (val), FFlagMomentsTTSComposerUncontrolledInput (upval), u93 (ref)
            -- upvalues: u88 (ref), u148 (val), u136 (val), u144 (val), FFlagMomentsTTSVoiceSelector (upval), u165 (ref)
            -- upvalues: setSelectedVoiceId (val), GetFFlagMomentsTTSStartTimePositioning (upval), playback (val)
            -- upvalues: clampTtsStartTime (upval), u152 (val), u156 (val), u173 (val)
            if u211.current or u222 == nil then
                return
            end

            local v1 = u222.getDraft(false)

            if v1 ~= nil and v1.text ~= nil then
                local v2 = #v1.text

                if v2 > 0 then
                    u211.current = true
                    u58(v1.text)

                    if FFlagMomentsTTSComposerUncontrolledInput and u93 and u88 then
                        u93.current = v1.text
                        u88(v1.text)
                    end

                    u148.current = v1.text
                    u136(true)
                    u144(v1.text)

                    if FFlagMomentsTTSVoiceSelector and v1.voiceId ~= nil and u165 ~= nil then
                        setSelectedVoiceId(v1.voiceId)
                        u165(v1.voiceId)
                    end

                    if GetFFlagMomentsTTSStartTimePositioning then
                        v2 = v1.startTime or 0
                        local v3 = playback.getDuration(false)

                        if v3 > 0 then
                            v2 = clampTtsStartTime(v2, v3)
                        end

                        u152(v2)
                        u156(v1.startTime or 0)
                    end

                    u173.current = true

                    return
                end
            end

            u211.current = true
        end,
        v23
    )

    v23 = {u198}
    useEffect(
        function()
            -- Line: 290
            -- upvalues: u198 (val), u148 (val), u136 (val), u173 (val), fireAnalyticsEvent (upval), EventNames (upval)
            -- upvalues: makeCreationEventFields (upval), ttsAudio (val), u177 (val), u185 (val), playback (val)
            -- upvalues: u169 (val), controller (val), DialogType (upval), u23 (val), failureError (val), u181 (val)
            if u198 == "ready" and u148.current ~= "" then
                u136(true)

                if u173.current then
                    return
                end

                u173.current = true
                fireAnalyticsEvent(
                    EventNames.EditingFlowVoiceGenerateSucceeded,
                    makeCreationEventFields.makeVoiceEventFields({
                        char_count = tostring(utf8.len(u148.current) or #u148.current),
                        tts_duration = tostring((ttsAudio.getTimeLength(false))),
                        voice_id = tostring((ttsAudio.getLoadedVoiceId(false))),
                    })
                )

                if u177.current then
                    u177.current = false
                    u185.current = playback.getPosition(false)

                    playback.play()

                    return
                end

                u185.current = u169
                playback.seek(u169)
                ttsAudio.seek(0)
                playback.play()
                ttsAudio.play()

                return
            end

            if u198 == "error" then
                u136(false)

                local v1 = ttsAudio.getErrorReason(false)
                local v2 = fireAnalyticsEvent
                local EditingFlowVoiceGenerateFailed = EventNames.EditingFlowVoiceGenerateFailed
                local makeVoiceEventFields_2 = makeCreationEventFields.makeVoiceEventFields
                local v3 = {failure_reason = tostring(v1 or "failure")}

                v2(EditingFlowVoiceGenerateFailed, makeVoiceEventFields_2(v3))

                if v1 ~= "moderated" and v1 ~= "tooManyDigits" then
                    local showModal = controller.showModal
                    local v4 = {modalType = DialogType.VoiceoverError}
                    local v5 = {}
                    v3 = u23[v1] or failureError
                    v5.message = v3

                    function v5.onTryAgain() -- Line: 337; upvalues: controller (upval), u181 (upval)
                        controller.dismissModal()

                        if u181.current ~= nil then
                            u181.current()
                        end
                    end

                    v5.onDismiss = controller.dismissModal
                    v4.modalProps = v5

                    showModal(v4)
                end
            end
        end,
        v23
    )

    local v24, u305 = useState(playback.getIsPlaying(false))
    local v25 = {playback}

    useEffect(
        function() -- Line: 352; upvalues: Signals (upval), u305 (val), playback (val)
            return Signals.createEffect(function(a1) -- Line: 353; upvalues: u305 (upval), playback (upval)
                u305(playback.getIsPlaying(a1))
            end)
        end,
        v25
    )

    v25 = {v24, u204, u169}
    useEffect(
        function()
            -- Line: 359
            -- upvalues: u204 (val), playback (val), u169 (val), ttsAudio (val)
            -- upvalues: GetFFlagMomentsTTSStartTimePositioning (upval)
            if u204 <= 0 then
                return
            end

            local v1 = playback.getIsPlaying(false)
            local v2 = u169 + u204
            local v3 = playback.getPosition(false)
            local v4 = false

            if u169 <= v3 then
                v4 = v3 < v2
            end

            if v1 and v4 then
                if u169 > 0 then
                    ttsAudio.seek(v3 - u169)
                end

                ttsAudio.play()

                return
            end

            if not v1 or GetFFlagMomentsTTSStartTimePositioning then
                ttsAudio.pause()
            end
        end,
        v25
    )

    v25 = {u204, u169}
    useEffect(
        function()
            -- Line: 385
            -- upvalues: u204 (val), u169 (val), Signals (upval), playback (val), u185 (val), ttsAudio (val)
            -- upvalues: GetFFlagMomentsTTSStartTimePositioning (upval)
            if u204 <= 0 then
                return
            end

            local u4 = u169 + u204

            return Signals.createEffect(function(a1)
                -- Line: 392
                -- upvalues: playback (upval), u185 (upval), u169 (upval), u4 (val), ttsAudio (upval)
                -- upvalues: GetFFlagMomentsTTSStartTimePositioning (upval)
                local v1 = playback.getPosition(a1)
                local current = u185.current
                u185.current = v1

                if not playback.getIsPlaying(false) then
                    return
                end

                local v2 = false

                if u169 <= v1 then
                    v2 = v1 < u4
                end

                if not (0.5 < current - v1) then
                    if GetFFlagMomentsTTSStartTimePositioning and current < u169 and v2 then
                        ttsAudio.seek(v1 - u169)
                        ttsAudio.play()
                    end

                    return
                end

                if v2 then
                    ttsAudio.seek(v1 - u169)
                    ttsAudio.play()

                    return
                end

                if not GetFFlagMomentsTTSStartTimePositioning then
                    return
                end

                ttsAudio.pause()
            end)
        end,
        v25
    )

    v25 = {u204, u169}
    v23 = useCallback(
        function(a1) -- Line: 421; upvalues: u204 (val), u169 (val), ttsAudio (val); types: a1: number
            if u204 <= 0 then
                return
            end

            local v1 = u169 + u204

            if u169 <= a1 and a1 < v1 then
                ttsAudio.seek(a1 - u169)
            end
        end,
        v25
    )
    local v26 = {u57, controller, u169, u73}
    local v27 = useCallback(
        function(a1)
            -- Line: 431
            -- upvalues: u143 (upval), FFlagMomentsTTSComposerUncontrolledInput (upval), u93 (ref), u88 (ref), u58 (val)
            -- upvalues: u57 (val), u109 (val), u105 (val), fireAnalyticsEvent (upval), EventNames (upval)
            -- upvalues: makeCreationEventFields (upval), controller (val), FFlagMomentsTTSVoiceSelector (upval)
            -- upvalues: u73 (val), u169 (val)
            -- types: a1: string
            local v1 = a1:gsub("[\r\n]+", " ")
            local v2 = nil

            for i, j in u143, v2 do
                v1 = v1:gsub(i, j)
            end

            v1 = v1:gsub("[^ -~]", "")

            if not FFlagMomentsTTSComposerUncontrolledInput or not u93 then
                if v1 ~= u57 or v1 == a1 then
                    u58(v1)
                else
                    u109.current = v1
                    u58(a1)
                end
            elseif u88 then
                u58(v1)

                u93.current = v1

                if v1 ~= a1 then
                    u88(a1)
                    u88(v1)
                end
            elseif v1 ~= u57 or v1 == a1 then
                u58(v1)
            else
                u109.current = v1
                u58(a1)
            end

            if v1 ~= "" and not u105.current then
                u105.current = true
                fireAnalyticsEvent(EventNames.EditingFlowVoiceTextEntered, makeCreationEventFields.makeVoiceEventFields())
            end

            local v3 = controller.getActiveSession(false)

            if v3 == nil then
                return
            end

            if FFlagMomentsTTSVoiceSelector then
                v2 = v3.getDraft(false)

                if v2 ~= nil and v2.text == v1 then
                    return
                end
            end

            v3.update(
                if v1 == "" then nil else {text = v1, voiceId = u73, startTime = u169}
            )
        end,
        v26
    )

    useLayoutEffect(function() -- Line: 491; upvalues: u109 (val), u58 (val)
        if u109.current ~= nil then
            local current = u109.current
            u109.current = nil

            u58(current)
        end
    end)

    v25 = useCallback(
        function(a1) -- Line: 500; upvalues: u97 (val); types: a1: userdata
            u97(a1.AbsoluteSize.X)
        end,
        {}
    )
    local FontSize = v7.Typography.BodyMedium.FontSize
    local v28 = {u57, u96, FontSize}
    local v29 = useMemo(
        function()
            -- Line: 507
            -- upvalues: measureTextLineCount (upval), u57 (val), u96 (val), FontSize (val), BuilderSans (upval)
            -- upvalues: u141 (upval), u139 (upval)
            return (math.max(u139, (measureTextLineCount(u57, u96 - 32, FontSize, BuilderSans, u141))))
        end,
        v28
    )
    local v30 = computeVoiceButtonState({
        text = u57,
        lastGeneratedText = u148.current,
        lastSavedText = v15,
        maxChars = v2,
        ttsState = u198,
        errorReason = v21,
        hasGenerated = v13,
        hasCleared = v14,
        startTime = u169,
        lastSavedStartTime = v17,
        voiceId = u73,
        lastSavedVoiceId = v18,
    })
    local isGenerating = v30.isGenerating
    local charCount = v30.charCount
    local isOverLimit = v30.isOverLimit
    local canGenerate = v30.canGenerate
    local showSave = v30.showSave

    if showSave then
        showSave = not u34
    end

    local isModerated = v30.isModerated
    local isTooManyDigits = v30.isTooManyDigits
    local u430 = React.useRef(false)
    local v31 = {u198}

    useEffect(
        function() -- Line: 546; upvalues: u198 (val), u430 (val)
            if u198 ~= "loading" then
                u430.current = false
            end
        end,
        v31
    )

    v31 = {u57, controller, canGenerate, u169, u73}
    local u483 = useCallback(
        function(a1, a2, a3, a4)
            -- Line: 560
            -- upvalues: u430 (val), ttsAudio (val), canGenerate (val), u101 (val)
            -- upvalues: FFlagMomentsTTSComposerUncontrolledInput (upval), u88 (ref), u93 (ref), u73 (val), u57 (val)
            -- upvalues: u148 (val), controller (val), u136 (val), u140 (val), u169 (val)
            -- upvalues: GetFFlagMomentsTTSStartTimePositioning (upval), playback (val), clampTtsStartTime (upval)
            -- upvalues: u152 (val), fireAnalyticsEvent (upval), EventNames (upval), makeCreationEventFields (upval)
            -- upvalues: u173 (val), u177 (val)
            -- types: a1: number?, a2: boolean?, a3: string?, a4: boolean?
            if u430.current or ttsAudio.getState(false) == "loading" then
                return
            end

            if not canGenerate and a3 == nil then
                return
            end

            if u101.current ~= nil then
                u101.current.releaseFocus()
            end

            if FFlagMomentsTTSComposerUncontrolledInput and u88 and u93 then
                u88(u93.current)
            end

            u430.current = true
            local v1 = a1 or u73
            local v2 = (a3 or u57):gsub("^%s*(.-)%s*$", "%1")
            u148.current = v2
            local v3 = controller.getActiveSession(false)

            if v2 == "" then
                u430.current = false
                controller.clearActiveTool()
                u136(false)
                u140(true)

                return
            end

            u140(false)

            local v4 = u169

            if GetFFlagMomentsTTSStartTimePositioning and not a4 then
                u152(if not a2 and not playback.getIsPlaying(false) then clampTtsStartTime(playback.getPosition(false), playback.getDuration(false)) else 0)

                if v4 > 0 and v4 ~= u169 then
                    local v5 = playback.getDuration(false)
                    fireAnalyticsEvent(
                        EventNames.EditingFlowVoiceoverStartTimeAdjusted,
                        makeCreationEventFields.makeVoiceEventFields({
                            source = "generate",
                            start_time_seconds = tostring(v4),
                            video_duration_seconds = tostring(v5),
                            start_time_fraction = tostring(if not (v5 > 0) then 0 else v4 / v5),
                        })
                    )
                end
            end

            if v3 ~= nil then
                v3.update({text = v2, voiceId = v1, startTime = v4})
            end

            fireAnalyticsEvent(EventNames.EditingFlowVoiceGeneratePressed, makeCreationEventFields.makeVoiceEventFields())

            u173.current = false
            u177.current = a4 == true

            ttsAudio.generate(v2, v1)
        end,
        v31
    )
    u181.current = u483
    local v32 = {u483}
    local v33 = useCallback(
        function() -- Line: 655; upvalues: u483 (val)
            u483()
        end,
        v32
    )
    local v34 = {controller, u169, u73}
    local u503 = useCallback(
        function()
            -- Line: 659
            -- upvalues: u148 (val), controller (val), u73 (val), u169 (val), u144 (val), u156 (val), u165 (ref)
            local current = u148.current
            local v1 = controller.getActiveSession(false)

            if v1 ~= nil then
                v1.update(
                    if current == "" then nil else {text = current, voiceId = u73, startTime = u169}
                )
            end

            u144(current)
            u156(u169)

            if u165 ~= nil then
                u165(u73)
            end

            controller.commitActiveTool()
        end,
        v34
    )
    v32 = nil

    if FFlagMomentsTTSVoiceSelector then
        v32 = useVoiceSelector({
            controller = controller,
            text = u57,
            canGenerate = canGenerate,
            selectedVoiceId = v8,
            onCreateVoiceover = u483,
            lastGeneratedTextRef = u148,
            createPreviewAudio = a1.createPreviewAudio,
        })
    end

    local onOpenVoiceSelector = if v32 == nil then nil else v32.onOpenVoiceSelector
    local v35 = {u112}

    useEffect(
        function() -- Line: 702; upvalues: u112 (val), u101 (val)
            if u112 > 0 and u101.current ~= nil then
                u101.current.focus()
            end
        end,
        v35
    )

    v35 = {controller, u34}
    local u588 = useCallback(
        function()
            -- Line: 709
            -- upvalues: u132 (val), u34 (val), u101 (val), fireAnalyticsEvent (upval), EventNames (upval)
            -- upvalues: makeCreationEventFields (upval), controller (val), u58 (val)
            -- upvalues: FFlagMomentsTTSComposerUncontrolledInput (upval), u93 (ref), u88 (ref), u136 (val), u140 (val)
            -- upvalues: u148 (val), u173 (val), u144 (val), u113 (val), DialogType (upval)
            u132.current = u34

            local function refocusIfEditing() -- Line: 711; upvalues: u132 (upval), u101 (upval)
                if u132.current and u101.current ~= nil then
                    u101.current.focus()
                end
            end

            fireAnalyticsEvent(EventNames.EditingFlowVoiceoverDeleteButtonPressed, makeCreationEventFields.makeVoiceEventFields())

            controller.showModal({
                modalType = DialogType.VoiceoverDelete,
                modalProps = {
                    onConfirm = function()
                        -- Line: 716
                        -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), makeCreationEventFields (upval)
                        -- upvalues: controller (upval), u101 (upval), u58 (upval)
                        -- upvalues: FFlagMomentsTTSComposerUncontrolledInput (upval), u93 (upval), u88 (upval)
                        -- upvalues: u136 (upval), u140 (upval), u148 (upval), u173 (upval), u144 (upval), u132 (upval)
                        -- upvalues: u113 (upval)
                        fireAnalyticsEvent(EventNames.EditingFlowVoiceoverDeleted, makeCreationEventFields.makeVoiceEventFields())
                        controller.dismissModal()

                        if u101.current ~= nil then
                            u101.current.releaseFocus()
                        end

                        u58("")

                        if FFlagMomentsTTSComposerUncontrolledInput and u93 and u88 then
                            u93.current = ""
                            u88("")
                        end

                        u136(false)
                        u140(false)

                        u148.current = ""
                        u173.current = false

                        controller.clearActiveTool()
                        controller.saveActiveTool()
                        u144("")

                        if u132.current then
                            u113(function(a1) -- Line: 742
                                return a1 + 1
                            end)
                        end
                    end,
                    onCancel = function()
                        -- Line: 747
                        -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), makeCreationEventFields (upval)
                        -- upvalues: controller (upval), u132 (upval), u101 (upval)
                        fireAnalyticsEvent(EventNames.EditingFlowVoiceoverDeleteCancelled, makeCreationEventFields.makeVoiceEventFields())
                        controller.dismissModal()

                        if u132.current and u101.current ~= nil then
                            u101.current.focus()
                        end
                    end,
                },
            })
        end,
        v35
    )
    local v36 = {showSave, u503, u483, u588, onOpenVoiceSelector}
    local v37 = useCallback(
        function(a1)
            -- Line: 773
            -- upvalues: FFlagMomentsTTSComposerUncontrolledInput (upval), u88 (ref), u93 (ref), u117 (val)
            -- upvalues: showSave (val), u503 (val), u483 (val), u121 (val), u588 (val), u128 (ref)
            -- upvalues: onOpenVoiceSelector (val)
            -- types: a1: userdata?
            local v1

            if FFlagMomentsTTSComposerUncontrolledInput and u88 and u93 then
                u88(u93.current)
            end

            if a1 == nil then
                return
            end

            local Position = a1.Position
            local current = u117.current
            local X = Position.X
            local Y = Position.Y

            if current ~= nil then
                local AbsolutePosition = current.AbsolutePosition
                local AbsoluteSize = current.AbsoluteSize
                v1 = false

                if AbsolutePosition.X <= X then
                    v1 = false

                    if X <= AbsolutePosition.X + AbsoluteSize.X then
                        v1 = false

                        if AbsolutePosition.Y <= Y then
                            v1 = Y <= AbsolutePosition.Y + AbsoluteSize.Y
                        end
                    end
                end
            else
                v1 = false
            end

            if v1 then
                if showSave then
                    u503()
                    return
                end

                u483()

                return
            end

            local current_2 = u121.current
            local X_2 = Position.X
            local Y_2 = Position.Y

            if current_2 ~= nil then
                local AbsolutePosition_2 = current_2.AbsolutePosition
                local AbsoluteSize_2 = current_2.AbsoluteSize
                v1 = false

                if AbsolutePosition_2.X <= X_2 then
                    v1 = false

                    if X_2 <= AbsolutePosition_2.X + AbsoluteSize_2.X then
                        v1 = false

                        if AbsolutePosition_2.Y <= Y_2 then
                            v1 = Y_2 <= AbsolutePosition_2.Y + AbsoluteSize_2.Y
                        end
                    end
                end
            else
                v1 = false
            end

            if v1 then
                u588()
                return
            end

            if u128 ~= nil and onOpenVoiceSelector ~= nil then
                local current_3 = u128.current
                local X_3 = Position.X
                local Y_3 = Position.Y

                if current_3 ~= nil then
                    local AbsolutePosition_3 = current_3.AbsolutePosition
                    local AbsoluteSize_3 = current_3.AbsoluteSize
                    v1 = false

                    if AbsolutePosition_3.X <= X_3 then
                        v1 = false

                        if X_3 <= AbsolutePosition_3.X + AbsoluteSize_3.X then
                            v1 = false

                            if AbsolutePosition_3.Y <= Y_3 then
                                v1 = Y_3 <= AbsolutePosition_3.Y + AbsoluteSize_3.Y
                            end
                        end
                    end
                else
                    v1 = false
                end

                if v1 then
                    onOpenVoiceSelector()
                end
            end
        end,
        v36
    )
    v35, u634 = useState(controller.preview.getCapture(false))
    local v38, u642 = useState(playback.getDuration(false))
    local v39 = {controller, playback}

    useEffect(
        function() -- Line: 806; upvalues: Signals (upval), u634 (val), controller (val), u642 (val), playback (val)
            return Signals.createEffect(function(a1)
                -- Line: 807
                -- upvalues: u634 (upval), controller (upval), u642 (upval), playback (upval)
                u634(controller.preview.getCapture(a1))
                u642(playback.getDuration(a1))
            end)
        end,
        v39
    )

    local overLimit = if not isOverLimit then
        if not isModerated then
            if not isTooManyDigits then
                if not isGenerating then v4.helperDefault else v4.generating
            else
                v4.tooManyDigitsError
        else
            v4.moderationError
    else
        v4.overLimit

    if u198 == "ready" then
        v1 = false

        if u204 > 0 then
            v1 = v38 > 0
        end
    else
        v1 = false

        if u198 == "playing" then
            v1 = false

            if u204 > 0 then
                v1 = v38 > 0
            end
        end
    end

    local u704 = React.useRef(u169)
    local v40 = {controller}
    local v41 = useCallback(
        function(a1)
            -- Line: 824
            -- upvalues: u152 (val), FFlagMomentsTTSStartTimeScrubberFollow (upval), u704 (val), controller (val)
            -- types: a1: number
            u152(a1)

            if FFlagMomentsTTSStartTimeScrubberFollow then
                u704.current = a1
            end

            local v1 = controller.getActiveSession(false)

            if v1 == nil then
                return
            end

            local v2 = v1.getDraft(false)

            if v2 ~= nil and v2.text ~= nil and v2.text ~= "" then
                v1.update({text = v2.text, voiceId = v2.voiceId, startTime = a1})
            end
        end,
        v40
    )
    local u721 = React.useRef(false)
    local u725 = React.useRef(0)
    local u730 = React.useRef(u204)
    local v42 = {u169, u204}

    useEffect(
        function() -- Line: 849; upvalues: u704 (val), u169 (val), u730 (val), u204 (val)
            u704.current = u169
            u730.current = u204
        end,
        v42
    )

    v42 = {playback}
    local v43 = useCallback(
        function() -- Line: 854; upvalues: u725 (val), u704 (val), playback (val), u721 (val)
            u725.current = u704.current

            if playback.getIsPlaying(false) then
                u721.current = true
                playback.pause()
            end
        end,
        v42
    )
    local v44 = {playback}
    local v45 = useCallback(
        function(a1)
            -- Line: 865
            -- upvalues: u721 (val), u704 (val), GetFFlagMomentsTTSStartTimePositioning (upval), u725 (val)
            -- upvalues: playback (val), fireAnalyticsEvent (upval), EventNames (upval), makeCreationEventFields (upval)
            -- upvalues: FFlagMomentsTTSStartTimeScrubberFollow (upval), ttsAudio (val), u730 (val)
            -- types: a1: boolean
            local v1
            local current = u721.current
            u721.current = false
            local current_2 = u704.current

            if GetFFlagMomentsTTSStartTimePositioning and current_2 ~= u725.current then
                v1 = playback.getDuration(false)
                fireAnalyticsEvent(
                    EventNames.EditingFlowVoiceoverStartTimeAdjusted,
                    makeCreationEventFields.makeVoiceEventFields({
                        source = "drag",
                        start_time_seconds = tostring(current_2),
                        video_duration_seconds = tostring(v1),
                        start_time_fraction = tostring(if not (v1 > 0) then 0 else current_2 / v1),
                    })
                )
            end

            if FFlagMomentsTTSStartTimeScrubberFollow and not a1 and current_2 ~= u725.current then
                playback.seek(current_2)
                ttsAudio.seek(0)
                playback.play()
                ttsAudio.play()

                return
            end

            v1 = playback.getPosition(false)
            local v2 = current_2 + u730.current

            if not (current_2 <= v1) or not (v1 < v2) then
                ttsAudio.pause()
            else
                ttsAudio.seek(v1 - current_2)
            end

            if current then
                playback.play()
            end
        end,
        v44
    )
    v42 = useTtsStartTimeDrag(GetFFlagMomentsTTSStartTimePositioning and v1, v38, v16, v41, v43, v45)
    v44 = {
        layoutOrder = a1.layoutOrder,
        playback = playback,
        capture = v35,
        onTimelineSeek = v23,
    }
    v44.playheadPosition = if not FFlagMomentsTTSStartTimeScrubberFollow then
        nil
    else
        if not v42.isSelected then nil else v16
    v44.showAudioWaveform = v1
    v44.audioDuration = u204
    v44.videoDuration = v38
    v44.startTime = v16
    v44.waveformDragDetectorRef = v42.dragDetectorRef
    v44.waveformSelected = v42.isSelected
    v44.waveformSamples = v22
    v44.text = if not FFlagMomentsTTSComposerUncontrolledInput then u57 else v10
    v44.textBoxRef = u101
    v44.composerContainerRef = v6
    v44.numLines = v29
    v44.onComposerResize = v25
    v44.onTextChanged = v27
    v44.onTextBoxFocusLost = v37
    v44.createButtonRef = u117
    v44.deleteButtonRef = u121
    v44.placeholderText = v4.placeholderText
    v44.isGenerating = isGenerating
    v44.isInputInvalid = isOverLimit or isModerated or isTooManyDigits
    v44.showVoiceSelector = FFlagMomentsTTSVoiceSelector
    v44.selectedVoiceName = if v9 == nil then nil else v9.name
    v44.onOpenVoiceSelector = onOpenVoiceSelector
    v44.voiceSelectorButtonRef = u128
    v44.helperText = overLimit
    v44.charCount = charCount
    v44.maxChars = v2
    v44.isOverLimit = isOverLimit
    v44.showSave = showSave
    v44.canGenerate = canGenerate
    v44.onSave = u503
    v44.onCreateVoiceover = v33
    v44.createText = v4.createText
    v44.saveText = v4.saveText
    v44.showDelete = v1
    v44.onDelete = u588

    return v44
end