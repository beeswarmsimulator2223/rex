-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Hooks.useInExpCustomSubmit
-- Decompile time: 11.32 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Promise = require(Parent.Promise)
local React = require(Parent.React)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local computeImpactedUserCount = require(GenericAbuseReporting.BeduiV2.Utils.computeImpactedUserCount)
require(GenericAbuseReporting.BeduiV2.Loaders.LoaderContext)

local reportHelper = require(GenericAbuseReporting.BeduiV2.Utils.reportHelper)
local useVoiceSnapshot = require(GenericAbuseReporting.BeduiV2.Hooks.Enrichment.useVoiceSnapshot).useVoiceSnapshot

require(GenericAbuseReporting.BeduiV2.Utils.appendReportAnythingTags)

local submitVoiceReport = reportHelper.submitVoiceReport
local submitChatReport = reportHelper.submitChatReport
local submitChatReportWithoutMessage = reportHelper.submitChatReportWithoutMessage
local submitAvatarReport = reportHelper.submitAvatarReport
local submitPlaceReport = reportHelper.submitPlaceReport

return {
    REPORT_MESSAGE_NOT_SHOWN_ITEM_ID = "__MSG_NOT_SHOWN_ID",
    useInExpCustomSubmit = function(a1)
        -- Line: 44
        -- upvalues: useVoiceSnapshot (val), React (val), computeImpactedUserCount (val), submitVoiceReport (val)
        -- upvalues: Promise (val), submitChatReportWithoutMessage (val), submitChatReport (val)
        -- upvalues: submitAvatarReport (val), submitPlaceReport (val)
        -- types: a1: table
        local u3 = useVoiceSnapshot(a1.voiceChatServiceManager)
        return React.useCallback(
            function(a1_2)
                -- Line: 48
                -- upvalues: u3 (val), computeImpactedUserCount (upval), a1 (val), submitVoiceReport (upval)
                -- upvalues: Promise (upval), submitChatReportWithoutMessage (upval), submitChatReport (upval)
                -- upvalues: submitAvatarReport (upval), submitPlaceReport (upval)
                if not a1_2.endpoint then
                    error("SubmissionConfig must have an endpoint")
                end

                if a1_2.endpoint == "voice" then
                    local current = u3.current
                    return submitVoiceReport(
                        a1_2,
                        {
                            sortedPlayerListUserIds = current.sortedPlayerListUserIds,
                            channelId = current.channelId,
                            voiceUserCount = current.voiceUserCount,
                            voiceImpactedUserCount = computeImpactedUserCount(a1.voiceChatServiceManager, a1_2.data.targetIdStr),
                            menuOpenedUnixMilli = a1.menuOpenTimeRef.current,
                        }
                    )
                end

                if a1_2.endpoint ~= "chat" then
                    if a1_2.endpoint == "avatar" then
                        return submitAvatarReport(a1_2, a1.reportAnythingSnapshotRef and a1.reportAnythingSnapshotRef.current)
                    end

                    if a1_2.endpoint == "place" then
                        return submitPlaceReport(a1_2, a1.reportAnythingSnapshotRef and a1.reportAnythingSnapshotRef.current)
                    end

                    return Promise.reject("Unknown in-experience submission endpoint: " .. tostring(a1_2.endpoint))
                end

                local inExpChatMessagesLoader = a1.inExpChatMessagesLoader

                if not inExpChatMessagesLoader then
                    return Promise.reject("inExpChatMessagesLoader is required for chat reports")
                end

                local custom = a1_2.data.custom

                if custom then
                    custom = a1_2.data.custom.textChatMessageId
                end

                if custom == "__MSG_NOT_SHOWN_ID" then
                    return submitChatReportWithoutMessage(a1_2)
                end

                return (inExpChatMessagesLoader.fetch({})):andThen(function(a1)
                    -- Line: 94
                    -- upvalues: custom (val), submitChatReport (upval), a1_2 (val)
                    local _ipairs_2, items
                    local v1 = {}
                    local v2 = {}
                    local _ipairs = ipairs

                    for i, v in _ipairs(
                        a1 or {}
                    ) do
                        _ipairs_2 = ipairs
                        items = v.items or {}

                        for i2, i3 in _ipairs_2(items) do
                            table.insert(
                                v1,
                                {channel = i3.meta.textChannel, messageId = i3.id}
                            )

                            if i3.id == custom then
                                table.insert(
                                    v2,
                                    {
                                        channel = i3.meta.textChannel,
                                        messageId = i3.id,
                                        presetId = i3.meta.presetId,
                                        presetChatVersion = i3.meta.presetChatVersion,
                                    }
                                )
                            end
                        end
                    end

                    return submitChatReport(
                        a1_2,
                        {eligibleMessages = v1, targetMessages = v2}
                    )
                end)
            end,
            {
                a1.voiceChatServiceManager,
                a1.inExpChatMessagesLoader,
                a1.menuOpenTimeRef,
                a1.reportAnythingSnapshotRef,
            }
        )
    end,
    useInExpClientActionHandlers = function(a1)
        -- Line: 143
        -- upvalues: useVoiceSnapshot (val), React (val), computeImpactedUserCount (val), submitVoiceReport (val)
        -- upvalues: Promise (val), submitChatReportWithoutMessage (val), submitChatReport (val)
        -- upvalues: submitAvatarReport (val), submitPlaceReport (val)
        -- types: a1: table
        local u3 = useVoiceSnapshot(a1.voiceChatServiceManager)
        local useCallback = React.useCallback
        local v1 = {a1.voiceChatServiceManager, a1.menuOpenTimeRef}
        local u10 = useCallback(
            function(a1_2)
                -- Line: 147
                -- upvalues: u3 (val), computeImpactedUserCount (upval), a1 (val), submitVoiceReport (upval)
                local current = u3.current
                return submitVoiceReport(
                    a1_2,
                    {
                        sortedPlayerListUserIds = current.sortedPlayerListUserIds,
                        channelId = current.channelId,
                        voiceUserCount = current.voiceUserCount,
                        voiceImpactedUserCount = computeImpactedUserCount(a1.voiceChatServiceManager, a1_2.data.targetIdStr),
                        menuOpenedUnixMilli = a1.menuOpenTimeRef.current,
                    }
                )
            end,
            v1
        )
        local useCallback_2 = React.useCallback
        local v2 = {a1.inExpChatMessagesLoader}
        local u16 = useCallback_2(
            function(a1_2)
                -- Line: 167
                -- upvalues: a1 (val), Promise (upval), submitChatReportWithoutMessage (upval), submitChatReport (upval)
                local inExpChatMessagesLoader = a1.inExpChatMessagesLoader

                if not inExpChatMessagesLoader then
                    return Promise.reject("inExpChatMessagesLoader is required for chat reports")
                end

                local custom = a1_2.data.custom

                if custom then
                    custom = a1_2.data.custom.textChatMessageId
                end

                if custom == "__MSG_NOT_SHOWN_ID" then
                    return submitChatReportWithoutMessage(a1_2)
                end

                return (inExpChatMessagesLoader.fetch({})):andThen(function(a1)
                    -- Line: 182
                    -- upvalues: custom (val), submitChatReport (upval), a1_2 (val)
                    local _ipairs_2, items
                    local v1 = {}
                    local v2 = {}
                    local _ipairs = ipairs

                    for i, v in _ipairs(
                        a1 or {}
                    ) do
                        _ipairs_2 = ipairs
                        items = v.items or {}

                        for i2, i3 in _ipairs_2(items) do
                            table.insert(
                                v1,
                                {channel = i3.meta.textChannel, messageId = i3.id}
                            )

                            if i3.id == custom then
                                table.insert(
                                    v2,
                                    {
                                        channel = i3.meta.textChannel,
                                        messageId = i3.id,
                                        presetId = i3.meta.presetId,
                                        presetChatVersion = i3.meta.presetChatVersion,
                                    }
                                )
                            end
                        end
                    end

                    return submitChatReport(
                        a1_2,
                        {eligibleMessages = v1, targetMessages = v2}
                    )
                end)
            end,
            v2
        )
        local useCallback_3 = React.useCallback
        local v3 = {a1.reportAnythingSnapshotRef}
        local u22 = useCallback_3(
            function(a1_2) -- Line: 206; upvalues: submitAvatarReport (upval), a1 (val)
                return submitAvatarReport(a1_2, a1.reportAnythingSnapshotRef and a1.reportAnythingSnapshotRef.current)
            end,
            v3
        )
        local useCallback_4 = React.useCallback
        local v4 = {a1.reportAnythingSnapshotRef}
        local u28 = useCallback_4(
            function(a1_2) -- Line: 213; upvalues: submitPlaceReport (upval), a1 (val)
                return submitPlaceReport(a1_2, a1.reportAnythingSnapshotRef and a1.reportAnythingSnapshotRef.current)
            end,
            v4
        )
        local u33 = React.useCallback(
            function(a1) -- Line: 220; upvalues: submitChatReportWithoutMessage (upval)
                return submitChatReportWithoutMessage(a1)
            end,
            {}
        )
        local useCallback_6 = React.useCallback
        local v5 = {a1.openInAppBugReport}
        local u39 = useCallback_6(
            function(a1_2) -- Line: 224; upvalues: a1 (val), Promise (upval)
                local openInAppBugReport = a1.openInAppBugReport

                if not openInAppBugReport then
                    return Promise.reject("openInAppBugReport is required for in-app bug reports")
                end

                openInAppBugReport()

                return Promise.resolve({responseBody = {}})
            end,
            v5
        )

        return (React.useMemo(
            function() -- Line: 233; upvalues: u10 (val), u16 (val), u22 (val), u28 (val), u33 (val), u39 (val)
                return {
                    voice = u10,
                    chat = u16,
                    avatar = u22,
                    place = u28,
                    legacyChat = u33,
                    inAppBugReport = u39,
                }
            end,
            {u10, u16, u22, u28, u33, u39}
        ))
    end,
}