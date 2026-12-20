-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatLandingTelemetryEvents
-- Decompile time: 35.09 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Telemetry = require(AppChat.Telemetry.Telemetry)

require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
require(Parent.SocialLuaAnalytics)

local DefaultTelemetryEvents = require(AppChat.Telemetry.DefaultTelemetryEvents)
local namedCounterConfigurationNoEmittedInfo = DefaultTelemetryEvents.namedCounterConfigurationNoEmittedInfo
local namedCounterConfigurationAndFormat = DefaultTelemetryEvents.namedCounterConfigurationAndFormat
local namedStatConfigurationAndFormat = DefaultTelemetryEvents.namedStatConfigurationAndFormat
local EVENT_INGEST_NO_EMITTED_INFO = DefaultTelemetryEvents.EVENT_INGEST_NO_EMITTED_INFO

return {
    AppChatVisible = Telemetry.new({
        name = "appChatVisible",
        description = "",
        lastUpdated = {2026, 10, 7},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.Navigation.Visible",
                function(a1) -- Line: 22; types: a1: table
                    return {
                        isChatEnabled = a1.isChatEnabled,
                        isChatLoading = a1.isChatLoading,
                        isInConversation = a1.isInConversation,
                    }
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 34; types: a1: table
                return {isChatEnabled = a1.isChatEnabled, isChatLoading = a1.isChatLoading}
            end)),
        },
    }),
    AppChatClosed = Telemetry.new({
        name = "appChatClosed",
        description = "",
        lastUpdated = {2026, 2, 9},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.Navigation.Closed",
                function(a1) -- Line: 48; types: a1: table
                    return {isChatEnabled = a1.isChatEnabled, isChatLoading = a1.isChatLoading}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 58; types: a1: table
                return {isChatEnabled = a1.isChatEnabled, isChatLoading = a1.isChatLoading}
            end)),
        },
    }),
    ScreenRendered = Telemetry.new({
        name = "chatLandingScreenRendered",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatLanding.Rendered",
                function(a1) -- Line: 72; types: a1: table
                    return {isChatEnabled = a1.isChatEnabled}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 79; types: a1: table
                return {isChatEnabled = a1.isChatEnabled}
            end)),
        },
    }),
    ChatEmptyStateScreenRendered = Telemetry.new({
        name = "chatEmptyStateScreenRendered",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatLanding.EmptyState.Rendered",
                function(a1) -- Line: 91; types: a1: table
                    return {emptyStateType = a1.emptyStateType}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 98; types: a1: table
                return {emptyStateType = a1.emptyStateType}
            end)),
        },
    }),
    ChatAddFriendsBtnClicked = Telemetry.new({
        name = "chatAddFriendsBtnClicked",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.Button.AddConnections"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatLandingSearchBtnClicked = Telemetry.new({
        name = "chatLandingSearchBtnClicked",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.Button.Search"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatLandingComposeBtnClicked = Telemetry.new({
        name = "chatLandingComposeBtnClicked",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.Button.Compose"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatLandingNotifBtnClicked = Telemetry.new({
        name = "chatLandingNotifBtnClicked",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.Button.Notifications"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatLandingSnoozeBtnClicked = Telemetry.new({
        name = "chatLandingSnoozeBtnClicked",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatLanding.Button.Snooze",
                function(a1) -- Line: 146; types: a1: table
                    return {isChatNotificationsMuted = a1.isChatNotificationsMuted}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 154; types: a1: table
                return {isChatNotificationsMuted = a1.isChatNotificationsMuted}
            end)),
        },
    }),
    ConversationCellRendered = Telemetry.new({
        name = "chatLandingConversationCellRendered",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatLanding.ConversationCell.Rendered",
                function(a1) -- Line: 167; types: a1: table
                    return {
                        isFiltered = a1.isFiltered,
                        hasUnreadMessages = a1.hasUnreadMessages,
                        selectedConversationModerationType = a1.selectedConversationModerationType,
                        selectedConversationUserPendingStatus = a1.selectedConversationUserPendingStatus,
                        osaAcknowledgementStatus = a1.osaAcknowledgementStatus,
                    }
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 188; types: a1: table
                return {
                    isFiltered = a1.isFiltered,
                    conversationListCount = a1.conversationListCount,
                    selectedConversationId = a1.selectedConversationId,
                    selectedIndex = a1.selectedIndex,
                    hasUnreadMessages = a1.hasUnreadMessages,
                    selectedConversationModerationType = a1.selectedConversationModerationType,
                    selectedConversationUserPendingStatus = a1.selectedConversationUserPendingStatus,
                    participantUserIds = a1.participantUserIds,
                    osaAcknowledgementStatus = a1.osaAcknowledgementStatus,
                }
            end)),
        },
    }),
    ConversationCellRenderedIndexStat = Telemetry.new({
        name = "chatLandingConversationCellRenderedIndexStat",
        description = "",
        lastUpdated = {2026, 1, 30},
        backendsList = {
            namedStatConfigurationAndFormat(
                "chatLandingConversationCellRenderedIndexStat",
                function(a1) -- Line: 218; types: a1: table
                    return {}
                end
            ),
        },
    }),
    ConversationClicked = Telemetry.new({
        name = "chatLandingConversationClicked",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatLanding.Button.Conversation",
                function(a1) -- Line: 230; types: a1: table
                    return {
                        isFiltered = a1.isFiltered,
                        hasUnreadMessages = a1.hasUnreadMessages,
                        selectedConversationModerationType = a1.selectedConversationModerationType,
                        selectedConversationUserPendingStatus = a1.selectedConversationUserPendingStatus,
                        osaAcknowledgementStatus = a1.osaAcknowledgementStatus,
                    }
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 250; types: a1: table
                return {
                    isFiltered = a1.isFiltered,
                    conversationListCount = a1.conversationListCount,
                    selectedConversationId = a1.selectedConversationId,
                    selectedIndex = a1.selectedIndex,
                    hasUnreadMessages = a1.hasUnreadMessages,
                    selectedConversationModerationType = a1.selectedConversationModerationType,
                    selectedConversationUserPendingStatus = a1.selectedConversationUserPendingStatus,
                    participantUserIds = a1.participantUserIds,
                    osaAcknowledgementStatus = a1.osaAcknowledgementStatus,
                    osaImpressionId = a1.osaImpressionId,
                }
            end)),
        },
    }),
    ConversationClickedIndexStat = Telemetry.new({
        name = "chatLandingConversationClickedIndexStat",
        description = "",
        lastUpdated = {2026, 1, 30},
        backendsList = {
            namedStatConfigurationAndFormat(
                "chatLandingConversationClickedIndexStat",
                function(a1) -- Line: 282; types: a1: table
                    return {}
                end
            ),
        },
    }),
    SearchStarted = Telemetry.new({
        name = "chatLandingSearchStarted",
        description = "A search session opened on the chat landing list. Once per session, on both the client-filter and backend-search paths.",
        lastUpdated = {2026, 9, 21},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.Search.Started"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    SearchResultsRendered = Telemetry.new({
        name = "chatLandingSearchResultsRendered",
        description = "A search query settled. Once per query, with the result count and outcome, which the cell events cannot express when zero cells render.",
        lastUpdated = {2026, 9, 21},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatLanding.Search.ResultsRendered",
                function(a1) -- Line: 305; types: a1: table
                    return {searchResultType = a1.searchResultType}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 314; types: a1: table
                return {
                    searchResultCount = a1.searchResultCount,
                    searchResultType = a1.searchResultType,
                    searchLatencyMs = a1.searchLatencyMs,
                }
            end)),
        },
    }),
    ChatLandingGroupsBtnClicked = Telemetry.new({
        name = "chatLandingGroupsBtnClicked",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.Button.Groups"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatLandingPvUpsellRendered = Telemetry.new({
        name = "chatLandingPvUpsellRendered",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.PvUpsell.Rendered"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatLandingPvUpsellDismissed = Telemetry.new({
        name = "chatLandingPvUpsellDismissed",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.PvUpsell.Dismissed"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatLandingPvUpsellContinueClicked = Telemetry.new({
        name = "chatLandingPvUpsellContinueClicked",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.PvUpsell.Button.Continue"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatLandingPvUpsellSucceeded = Telemetry.new({
        name = "chatLandingPvUpsellSucceeded",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.PvUpsell.Succeeded"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatLandingPvUpsellFailed = Telemetry.new({
        name = "chatLandingPvUpsellFailed",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.PvUpsell.Failed"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatLandingUnfilteredThreadsFtuxRendered = Telemetry.new({
        name = "chatLandingUnfilteredThreadsFtuxRendered",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.UnfilteredThreadsFtux.Rendered"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatLandingUnfilteredThreadsFtuxDismissed = Telemetry.new({
        name = "chatLandingUnfilteredThreadsFtuxDismissed",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.UnfilteredThreadsFtux.Dismissed"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ChatLandingUnfilteredThreadsFtuxLearnMoreClicked = Telemetry.new({
        name = "chatLandingUnfilteredThreadsFtuxLearnMoreClicked",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatLanding.UnfilteredThreadsFtux.Button.LearnMore"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
}