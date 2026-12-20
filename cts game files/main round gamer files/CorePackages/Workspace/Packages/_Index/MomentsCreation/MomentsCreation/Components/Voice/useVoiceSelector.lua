-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Voice.useVoiceSelector
-- Decompile time: 7.97 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useMemo = React.useMemo
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local voiceCatalog = require(MomentsCreation.Components.Voice.voiceCatalog)
local createTTSAudioManager = require(MomentsCreation.Audio.createTTSAudioManager)
local DialogType = require(MomentsCreation.Enums.DialogType)

require(MomentsCreation.Types.CreationFlowTypes)

local EventNames = MomentsCommon.Analytics.EventNames
local FStringMomentsTTSPreviewText = require(MomentsCreation.Flags.FStringMomentsTTSPreviewText)

local function trimWhitespace(a1) -- Line: 34; types: a1: string
    return (a1:gsub("^%s*(.-)%s*$", "%1"))
end

return function(a1)
    -- Line: 60
    -- upvalues: createTTSAudioManager (val), React (val), useMemo (val), Signals (val), useEffect (val)
    -- upvalues: useCallback (val), fireAnalyticsEvent (val), EventNames (val), makeCreationEventFields (val)
    -- upvalues: FStringMomentsTTSPreviewText (val), DialogType (val), voiceCatalog (val)
    -- types: a1: table
    local controller = a1.controller
    local playback = controller.preview.playback
    local ttsAudio = controller.ttsAudio

    assert(ttsAudio ~= nil, "useVoiceSelector requires controller.ttsAudio")

    local setSelectedVoiceId = controller.setSelectedVoiceId
    local selectedVoiceId = a1.selectedVoiceId
    local text = a1.text
    local canGenerate = a1.canGenerate
    local onCreateVoiceover = a1.onCreateVoiceover
    local lastGeneratedTextRef = a1.lastGeneratedTextRef
    local createPreviewAudio = a1.createPreviewAudio

    if not createPreviewAudio then
        function createPreviewAudio() -- Line: 75; upvalues: createTTSAudioManager (upval), controller (val)
            return createTTSAudioManager(nil, controller.ttsAudioParent)
        end
    end

    local u24 = React.useRef(nil)
    local u28 = React.useRef(nil)
    local u32 = React.useRef(false)
    local u36 = useMemo(
        function() -- Line: 85; upvalues: Signals (upval)
            local v1, v2 = Signals.createSignal(nil)
            return {get = v1, set = v2}
        end,
        {}
    )

    local function ensurePreviewAudio()
        -- Line: 90
        -- upvalues: u24 (val), createPreviewAudio (val), u28 (val), Signals (upval), u32 (val), u36 (val)
        local current = u24.current

        if current ~= nil then
            return current
        end

        local u3 = createPreviewAudio()
        u24.current = u3
        u28.current = Signals.createEffect(function(a1) -- Line: 97; upvalues: u3 (val), u32 (upval), u36 (upval)
            local v1 = u3.getState(a1)

            if v1 == "ready" and u32.current then
                u32.current = false
                u3.seek(0)
                u3.play()
            end

            if v1 ~= "loading" then
                u36.set(nil)
            end
        end)

        return u3
    end

    useEffect(
        function() -- Line: 112; upvalues: u28 (val), u24 (val)
            return function() -- Line: 113; upvalues: u28 (upval), u24 (upval)
                if u28.current ~= nil then
                    u28.current()

                    u28.current = nil
                end

                if u24.current ~= nil then
                    u24.current.destroy()

                    u24.current = nil
                end
            end
        end,
        {}
    )

    local v1 = {text}
    local u50 = useCallback(
        function(a1)
            -- Line: 128
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), makeCreationEventFields (upval), text (val)
            -- upvalues: FStringMomentsTTSPreviewText (upval), ttsAudio (val), u24 (val), createPreviewAudio (val)
            -- upvalues: u28 (val), Signals (upval), u32 (val), u36 (val)
            -- types: a1: number
            local v1
            fireAnalyticsEvent(
                EventNames.EditingFlowVoicePreviewPlayed,
                makeCreationEventFields.makeVoiceEventFields({voice_id = tostring(a1)})
            )

            local v2 = text:gsub("^%s*(.-)%s*$", "%1")

            if v2 == "" then
                v2 = FStringMomentsTTSPreviewText
            end

            ttsAudio.pause()

            local current = u24.current

            if current == nil then
                local u27 = createPreviewAudio()
                u24.current = u27
                u28.current = Signals.createEffect(function(a1)
                    -- Line: 97
                    -- upvalues: u27 (val), u32 (upval), u36 (upval)
                    local v1 = u27.getState(a1)

                    if v1 == "ready" and u32.current then
                        u32.current = false
                        u27.seek(0)
                        u27.play()
                    end

                    if v1 ~= "loading" then
                        u36.set(nil)
                    end
                end)
                v1 = u27
            else
                v1 = current
            end

            if v1.getState(false) ~= "loading"
                and v1.getLoadedVoiceId(false) == a1
                and v1.getLoadedText(false) == v2 then
                v1.seek(0)
                v1.play()

                return
            end

            u32.current = true
            u36.set(a1)
            v1.generate(v2, a1)
        end,
        v1
    )
    local v2 = {u36}
    local u55 = useCallback(
        function() -- Line: 156; upvalues: u32 (val), u24 (val), u36 (val)
            u32.current = false

            if u24.current ~= nil then
                u24.current.pause()
            end

            u36.set(nil)
        end,
        v2
    )
    local u59 = React.useRef(false)
    local v3 = {controller, playback, u55}
    local u69 = useCallback(
        function() -- Line: 167; upvalues: u55 (val), controller (val), u59 (val), playback (val)
            u55()
            controller.dismissModal()

            if u59.current then
                u59.current = false
                playback.play()
            end
        end,
        v3
    )
    local v4 = {controller, canGenerate, selectedVoiceId, u69, onCreateVoiceover, u55, text}
    local u85 = useCallback(
        function(a1)
            -- Line: 182
            -- upvalues: selectedVoiceId (val), setSelectedVoiceId (val), fireAnalyticsEvent (upval), EventNames (upval)
            -- upvalues: makeCreationEventFields (upval), canGenerate (val), text (val), u55 (val), controller (val)
            -- upvalues: u59 (val), onCreateVoiceover (val), lastGeneratedTextRef (val), u69 (val)
            -- types: a1: number
            local v1

            if a1 ~= selectedVoiceId then
                setSelectedVoiceId(a1)

                fireAnalyticsEvent(
                    EventNames.EditingFlowVoiceSelected,
                    makeCreationEventFields.makeVoiceEventFields({voice_id = tostring(a1)})
                )
            end

            if canGenerate and text:gsub("^%s*(.-)%s*$", "%1") ~= "" then
                u55()
                controller.dismissModal()

                local current = u59.current
                u59.current = false

                onCreateVoiceover(a1, current)

                return
            end

            if v1 and lastGeneratedTextRef.current ~= "" then
                u55()
                controller.dismissModal()

                u59.current = false
                onCreateVoiceover(a1, false, lastGeneratedTextRef.current, true)

                return
            end

            u69()
        end,
        v4
    )
    local v5 = {controller, playback, selectedVoiceId, u85, u50, u69}

    return {
        onOpenVoiceSelector = useCallback(
            function()
                -- Line: 230
                -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), makeCreationEventFields (upval)
                -- upvalues: playback (val), u59 (val), controller (val), DialogType (upval), voiceCatalog (upval)
                -- upvalues: selectedVoiceId (val), u85 (val), u69 (val), u50 (val), u36 (val)
                fireAnalyticsEvent(EventNames.EditingFlowVoiceSelectorOpened, makeCreationEventFields.makeVoiceEventFields())

                if not playback.getIsPlaying(false) then
                    u59.current = false
                else
                    u59.current = true
                    playback.pause()
                end

                controller.showModal({
                    modalType = DialogType.VoiceSelector,
                    modalProps = {
                        voices = voiceCatalog.getOrderedVoices(),
                        selectedVoiceId = selectedVoiceId,
                        onSelect = u85,
                        onClose = u69,
                        onAudition = u50,
                        getAuditioningVoiceId = u36.get,
                    },
                })
            end,
            v5
        ),
    }
end