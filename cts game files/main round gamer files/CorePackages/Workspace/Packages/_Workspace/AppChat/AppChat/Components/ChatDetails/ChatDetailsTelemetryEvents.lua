-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ChatDetailsTelemetryEvents
-- Decompile time: 4.25 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Telemetry = require(AppChat.Telemetry.Telemetry)

require(AppChat.Telemetry.Layers.ChatDetailsTelemetryLayer)
require(AppChat.Telemetry.Layers.ChatDialogTelemetryLayer)
require(Parent.SocialLuaAnalytics)

local DefaultTelemetryEvents = require(AppChat.Telemetry.DefaultTelemetryEvents)
local namedCounterConfigurationNoEmittedInfo_2 = DefaultTelemetryEvents.namedCounterConfigurationNoEmittedInfo
local namedCounterConfigurationAndFormat = DefaultTelemetryEvents.namedCounterConfigurationAndFormat
local EVENT_INGEST_NO_EMITTED_INFO = DefaultTelemetryEvents.EVENT_INGEST_NO_EMITTED_INFO
local namedCounterConfigurationNoEmittedInfo = DefaultTelemetryEvents.namedCounterConfigurationNoEmittedInfo
local EVENT_INGEST_NO_EMITTED_INFO_2 = DefaultTelemetryEvents.EVENT_INGEST_NO_EMITTED_INFO

return {
    ScreenRendered = Telemetry.new({
        name = "chatDetailsRendered",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 28; types: a1: table
                return {isGroupConversation = a1.isGroupConversation}
            end),
            (namedCounterConfigurationAndFormat(
                "AppChat.ChatDetails.Rendered",
                function(a1) -- Line: 34; types: a1: table
                    return {isGroupConversation = a1.isGroupConversation}
                end
            )),
        },
    }),
    ChatDetailsLeaveGroupBtnClicked = Telemetry.new({
        name = "chatDetailsLeaveGroupBtnClicked",
        description = "",
        lastUpdated = {2025, 7, 14},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo_2("AppChat.ChatDetails.Button.LeaveGroup"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatDetailsCreateUnfilteredChatCellClicked = Telemetry.new({
        name = "chatDetailsCreateUnfilteredChatCellClicked",
        description = "",
        lastUpdated = {2025, 7, 14},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo_2("AppChat.ChatDetails.Button.CreateUnfilteredChat"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatDetailsCreateUnfilteredChatCellRendered = Telemetry.new({
        name = "chatDetailsCreateUnfilteredChatCellRendered",
        description = "",
        lastUpdated = {2025, 7, 14},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo_2("AppChat.ChatDetails.CreateUnfilteredChatCell.Rendered"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatDetailsAddFriendsBtnClicked = Telemetry.new({
        name = "chatDetailsAddFriendsBtnClicked",
        description = "",
        lastUpdated = {2025, 7, 14},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo_2("AppChat.ChatDetails.Button.AddFriends"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    LeaveGroupDialogRendered = Telemetry.new({
        name = "chatDetailsLeaveGroupDialogRendered",
        description = "",
        lastUpdated = {2025, 7, 14},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.Dialog.LeaveGroup.Rendered"),
            EVENT_INGEST_NO_EMITTED_INFO_2,
        },
    }),
    LeaveGroupDialogLeaveClicked = Telemetry.new({
        name = "chatDetailsLeaveGroupDialogLeaveClicked",
        description = "",
        lastUpdated = {2025, 7, 14},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.Dialog.LeaveGroup.Button.Leave"),
            EVENT_INGEST_NO_EMITTED_INFO_2,
        },
    }),
    LeaveGroupDialogStayClicked = Telemetry.new({
        name = "chatDetailsLeaveGroupDialogStayClicked",
        description = "",
        lastUpdated = {2025, 7, 14},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.Dialog.LeaveGroup.Button.Stay"),
            EVENT_INGEST_NO_EMITTED_INFO_2,
        },
    }),
    ParticipantDialogReportUserClicked = Telemetry.new({
        name = "chatDetailsReportUserClicked",
        description = "",
        lastUpdated = {2025, 7, 14},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.Dialog.ParticipantDetails.Button.ReportUser"),
            EVENT_INGEST_NO_EMITTED_INFO_2,
        },
    }),
    ParticipantDialogChatClicked = Telemetry.new({
        name = "chatDetailsParticipantDialogChatClicked",
        description = "",
        lastUpdated = {2026, 4, 2},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.Dialog.ParticipantDetails.Button.Chat"),
            EVENT_INGEST_NO_EMITTED_INFO_2,
        },
    }),
}