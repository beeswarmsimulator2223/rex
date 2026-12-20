-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.createComposerDictationTelemetry
-- Decompile time: 10.86 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local dictationDraftState = require(script.Parent.dictationDraftState)

return function(a1)
    -- Line: 48
    -- upvalues: dictationDraftState (val), sendBuildExperienceEvent (val)
    -- types: a1: table
    local clock = a1.clock

    if not clock then
        clock = os.clock
    end

    local draft = a1.draft

    if not draft then
        draft = dictationDraftState.create()
    end

    local u8 = "composer"
    local u9 = nil
    local u10 = 0
    local u11 = nil

    local function send(a1_2, a2)
        -- Line: 57
        -- upvalues: a1 (val), u8 (ref), sendBuildExperienceEvent (upval)
        -- types: a2: table
        a2.surface = a1.surface
        a2.entry_point = u8
        local v1 = if a1.getGranularity == nil then {} else a1.getGranularity()

        sendBuildExperienceEvent(a1_2, v1, a2)
    end

    return {
        logMicTap = function(a1_2)
            -- Line: 65
            -- upvalues: u8 (ref), u9 (ref), a1 (val), sendBuildExperienceEvent (upval)
            -- types: a1_2: string
            u9 = nil
            local v1 = {surface = a1.surface, entry_point = a1_2}
            local v2 = if a1.getGranularity == nil then {} else a1.getGranularity()

            sendBuildExperienceEvent("DICTATION_MIC_CLICK", v2, v1)
        end,
        logPermission = function(a1_2)
            -- Line: 70
            -- upvalues: a1 (val), u8 (ref), sendBuildExperienceEvent (upval)
            -- types: a1_2: string
            local v1 = {status = a1_2, surface = a1.surface, entry_point = u8}
            local v2 = if a1.getGranularity == nil then {} else a1.getGranularity()

            sendBuildExperienceEvent("DICTATION_PERMISSION", v2, v1)
        end,
        logRecordingStart = function() -- Line: 73; upvalues: u10 (ref), a1 (val), u8 (ref), sendBuildExperienceEvent (upval)
            u10 = 0
            local v1 = {mode = "standard", surface = a1.surface, entry_point = u8}
            local v2 = if a1.getGranularity == nil then {} else a1.getGranularity()

            sendBuildExperienceEvent("DICTATION_RECORDING_START", v2, v1)
        end,
        logRecordingStop = function(a1_2, a2)
            -- Line: 77
            -- upvalues: u9 (ref), clock (val), u10 (ref), a1 (val), u8 (ref), sendBuildExperienceEvent (upval)
            -- types: a1_2: string, a2: number
            u9 = clock()
            u10 = math.floor(a2 * 1000)
            local v1 = {
                mode = "standard",
                trigger = a1_2,
                duration_ms = tostring((math.floor(a2 * 1000))),
                surface = a1.surface,
                entry_point = u8,
            }
            local v2 = if a1.getGranularity == nil then {} else a1.getGranularity()

            sendBuildExperienceEvent("DICTATION_RECORDING_STOP", v2, v1)
        end,
        logTranscription = function(a1_2, a2)
            -- Line: 86
            -- upvalues: u9 (ref), clock (val), u11 (ref), a1 (val), u8 (ref), sendBuildExperienceEvent (upval)
            -- types: a1_2: string, a2: number
            local v1 = {mode = "standard", outcome = a1_2, char_count = tostring(a2)}

            if u9 ~= nil and a1_2 ~= "no_speech" then
                v1.latency_ms = tostring((math.floor(((clock()) - u9) * 1000)))
            end

            u9 = nil
            local v2 = u11
            u11 = nil

            if a1_2 == "inserted" and v2 ~= nil then
                v1.had_existing_text = tostring(0 < v2.existingChars)
                v1.existing_chars = tostring(v2.existingChars)
                v1.dictation_index = tostring(v2.index)
            end

            v1.surface = a1.surface
            v1.entry_point = u8
            local v3 = if a1.getGranularity == nil then {} else a1.getGranularity()

            sendBuildExperienceEvent("DICTATION_TRANSCRIPTION", v3, v1)
        end,
        logError = function(a1_2)
            -- Line: 106
            -- upvalues: u9 (ref), a1 (val), u8 (ref), sendBuildExperienceEvent (upval)
            -- types: a1_2: string
            u9 = nil
            local v1 = {mode = "standard", reason = a1_2, surface = a1.surface, entry_point = u8}
            local v2 = if a1.getGranularity == nil then {} else a1.getGranularity()

            sendBuildExperienceEvent("DICTATION_ERROR", v2, v1)
        end,
        markDictatedText = function(a1, a2, a3)
            -- Line: 110
            -- upvalues: draft (val), u10 (ref), u11 (ref)
            -- types: a1: string, a2: number, a3: number
            if a3 == 0 then
                draft.dictatedText = nil
                draft.dictationCount = 0
                draft.dictatedMs = 0
            end

            draft.dictatedCharCount = if draft.dictatedText == nil then
                a2
            else
                draft.dictatedCharCount + a2
            draft.dictatedText = a1
            draft.dictationCount = draft.dictationCount + 1
            draft.dictatedMs = draft.dictatedMs + u10
            u10 = 0
            u11 = {existingChars = a3, index = draft.dictationCount}
        end,
        logSend = function(a1_2)
            -- Line: 127
            -- upvalues: draft (val), a1 (val), u8 (ref), sendBuildExperienceEvent (upval)
            -- types: a1_2: string
            local dictatedText = draft.dictatedText

            if dictatedText == nil then
                return
            end

            local dictationCount = draft.dictationCount
            local dictatedMs = draft.dictatedMs
            draft.dictatedText = nil
            draft.dictationCount = 0
            draft.dictatedMs = 0
            local v1 = {
                was_edited = tostring(a1_2 ~= dictatedText),
                dictated_chars = tostring(draft.dictatedCharCount),
                sent_chars = tostring(#a1_2),
                dictation_count = tostring(dictationCount),
                dictated_ms = tostring(dictatedMs),
                surface = a1.surface,
                entry_point = u8,
            }
            local v2 = if a1.getGranularity == nil then {} else a1.getGranularity()

            sendBuildExperienceEvent("DICTATION_SEND", v2, v1)
        end,
    }
end