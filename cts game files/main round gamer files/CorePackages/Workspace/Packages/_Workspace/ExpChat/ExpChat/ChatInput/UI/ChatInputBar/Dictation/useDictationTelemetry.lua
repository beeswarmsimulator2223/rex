-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.useDictationTelemetry
-- Decompile time: 8.59 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local DictationMode = require(script.Parent.DictationMode)
local DictationAnalytics = require(script.Parent.DictationAnalytics)

require(script.Parent.requestMicPermission)

local FFlagExpChatDictationGrafanaMetrics = require(ExpChat.Flags.FFlagExpChatDictationGrafanaMetrics)
local FFlagDictationTranscriptionFinished = (require(Parent.SharedFlags)).FFlagDictationTranscriptionFinished

return function()
    -- Line: 35
    -- upvalues: React (val), DictationAnalytics (val), FFlagExpChatDictationGrafanaMetrics (val), DictationMode (val)
    -- upvalues: FFlagDictationTranscriptionFinished (val)
    local u3 = React.useRef(nil)
    return {
        logMicClick = React.useCallback(
            function(a1, a2)
                -- Line: 38
                -- upvalues: DictationAnalytics (upval), FFlagExpChatDictationGrafanaMetrics (upval)
                DictationAnalytics.fire(
                    DictationAnalytics.Events.MicClick,
                    {
                        [DictationAnalytics.Properties.SttMode] = a1,
                        [DictationAnalytics.Properties.EntryPoint] = a2,
                    }
                )

                if FFlagExpChatDictationGrafanaMetrics then
                    DictationAnalytics.reportStartedCounter(a1, a2)
                end
            end,
            {}
        ),
        logPermissionResolved = React.useCallback(
            function(a1, a2)
                -- Line: 48
                -- upvalues: DictationAnalytics (upval), FFlagExpChatDictationGrafanaMetrics (upval)
                DictationAnalytics.fire(
                    DictationAnalytics.Events.PermissionPrompt,
                    {
                        [DictationAnalytics.Properties.SttMode] = a1,
                        [DictationAnalytics.Properties.Status] = a2,
                    }
                )

                if FFlagExpChatDictationGrafanaMetrics then
                    DictationAnalytics.reportPermissionCounter(a1, a2)
                end
            end,
            {}
        ),
        logRecordingStart = React.useCallback(
            function(a1, a2) -- Line: 58; upvalues: DictationAnalytics (upval)
                DictationAnalytics.fire(
                    DictationAnalytics.Events.RecordingStart,
                    {
                        [DictationAnalytics.Properties.SttMode] = a1,
                        [DictationAnalytics.Properties.TriggerType] = a2,
                    }
                )
            end,
            {}
        ),
        logRecordingStop = React.useCallback(
            function(a1, a2, a3, a4)
                -- Line: 66
                -- upvalues: DictationAnalytics (upval), FFlagExpChatDictationGrafanaMetrics (upval)
                -- types: a3: number, a4: number?
                DictationAnalytics.fire(
                    DictationAnalytics.Events.RecordingStop,
                    {
                        [DictationAnalytics.Properties.SttMode] = a1,
                        [DictationAnalytics.Properties.TriggerType] = a2,
                        [DictationAnalytics.Properties.DurationSeconds] = a3,
                        [DictationAnalytics.Properties.CharCount] = a4,
                    }
                )

                if FFlagExpChatDictationGrafanaMetrics
                    and a2 ~= DictationAnalytics.TriggerTypes.AutoChunk then
                    DictationAnalytics.reportEndedCounter(a1, a2)
                end
            end,
            {}
        ),
        logSpeechStarted = React.useCallback(
            function() -- Line: 87; upvalues: u3 (val), DictationAnalytics (upval), DictationMode (upval)
                u3.current = os.clock()
                local fire = DictationAnalytics.fire
                local RecordingStart = DictationAnalytics.Events.RecordingStart
                local v1 = {}
                v1[DictationAnalytics.Properties.SttMode] = DictationMode.Continuous
                v1[DictationAnalytics.Properties.TriggerType] = DictationAnalytics.TriggerTypes.AutoChunk

                fire(RecordingStart, v1)
            end,
            {}
        ),
        logTranscription = React.useCallback(
            function(a1, a2, a3)
                -- Line: 95
                -- upvalues: DictationMode (upval), u3 (val), DictationAnalytics (upval)
                -- upvalues: FFlagExpChatDictationGrafanaMetrics (upval)
                -- types: a1: string, a3: boolean
                local v1 = #a1

                if a2 == DictationMode.Continuous then
                    local current = u3.current
                    local fire = DictationAnalytics.fire
                    local RecordingStop = DictationAnalytics.Events.RecordingStop
                    local v2 = {}
                    v2[DictationAnalytics.Properties.SttMode] = DictationMode.Continuous
                    v2[DictationAnalytics.Properties.TriggerType] = DictationAnalytics.TriggerTypes.AutoChunk
                    v2[DictationAnalytics.Properties.CharCount] = v1
                    local DurationSeconds = DictationAnalytics.Properties.DurationSeconds
                    v2[DurationSeconds] = if not current then nil else os.clock() - current

                    fire(RecordingStop, v2)

                    u3.current = nil
                end

                DictationAnalytics.fire(
                    DictationAnalytics.Events.TranscriptionDone,
                    {
                        [DictationAnalytics.Properties.SttMode] = a2,
                        [DictationAnalytics.Properties.Success] = a3,
                        [DictationAnalytics.Properties.CharCount] = v1,
                    }
                )

                if FFlagExpChatDictationGrafanaMetrics then
                    DictationAnalytics.reportTranscriptionCounter(a2, a3)
                end
            end,
            {}
        ),
        logTranscriptionFailed = React.useCallback(
            function(a1, a2)
                -- Line: 119
                -- upvalues: DictationAnalytics (upval), FFlagDictationTranscriptionFinished (upval)
                -- upvalues: FFlagExpChatDictationGrafanaMetrics (upval)
                -- types: a2: string?
                local fire = DictationAnalytics.fire
                local TranscriptionDone = DictationAnalytics.Events.TranscriptionDone
                local v1 = {
                    [DictationAnalytics.Properties.SttMode] = a1,
                    [DictationAnalytics.Properties.Success] = false,
                }
                local v2 = if not FFlagDictationTranscriptionFinished then nil else a2
                v1[DictationAnalytics.Properties.ErrorReason] = v2

                fire(TranscriptionDone, v1)

                if FFlagExpChatDictationGrafanaMetrics then
                    DictationAnalytics.reportTranscriptionCounter(a1, false)
                end
            end,
            {}
        ),
        logMicToastShown = React.useCallback(
            function(a1, a2) -- Line: 132; upvalues: DictationAnalytics (upval); types: a2: boolean
                DictationAnalytics.fire(
                    DictationAnalytics.Events.MicToastShown,
                    {
                        [DictationAnalytics.Properties.SttMode] = a1,
                        [DictationAnalytics.Properties.CanDeepLink] = a2,
                    }
                )
            end,
            {}
        ),
        logMicToastActivated = React.useCallback(
            function(a1, a2) -- Line: 139; upvalues: DictationAnalytics (upval); types: a2: boolean
                DictationAnalytics.fire(
                    DictationAnalytics.Events.MicToastActivated,
                    {
                        [DictationAnalytics.Properties.SttMode] = a1,
                        [DictationAnalytics.Properties.CanDeepLink] = a2,
                    }
                )
            end,
            {}
        ),
        logMicToastDismissed = React.useCallback(
            function(a1, a2) -- Line: 147; upvalues: DictationAnalytics (upval)
                DictationAnalytics.fire(
                    DictationAnalytics.Events.MicToastDismiss,
                    {
                        [DictationAnalytics.Properties.SttMode] = a1,
                        [DictationAnalytics.Properties.DismissReason] = a2,
                    }
                )
            end,
            {}
        ),
    }
end