-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ChatConversationTelemetryEvents
-- Decompile time: 29.60 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Telemetry = require(AppChat.Telemetry.Telemetry)

require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
require(AppChat.Analytics.Enums.ConversationActionType)
require(Parent.SocialLuaAnalytics)

local DefaultTelemetryEvents = require(AppChat.Telemetry.DefaultTelemetryEvents)
local FFlagAppChatEnableMessageContextMenu = require(AppChat.Flags.FFlagAppChatEnableMessageContextMenu)

require(script.Parent.MessageReactions.ReactionTelemetryConstants)

local namedCounterConfigurationNoEmittedInfo = DefaultTelemetryEvents.namedCounterConfigurationNoEmittedInfo
local namedCounterConfigurationAndFormat = DefaultTelemetryEvents.namedCounterConfigurationAndFormat
local EVENT_INGEST_NO_EMITTED_INFO = DefaultTelemetryEvents.EVENT_INGEST_NO_EMITTED_INFO

local function targetMessageFormatFunction() -- Line: 22; upvalues: DefaultTelemetryEvents (val)
    return DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 23; types: a1: table
        return {
            targetMessageId = a1.targetMessageId,
            targetMessageSenderId = a1.targetMessageSenderId,
            targetMessageSentAt = a1.targetMessageSentAt,
            targetMessageLength = a1.targetMessageLength,
            targetMessageVisibility = a1.targetMessageVisibility,
        }
    end)
end

return {
    ScreenRendered = Telemetry.new({
        name = "conversationScreenRendered",
        description = "",
        lastUpdated = {2025, 7, 31},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.Rendered"),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 47; types: a1: table
                return {loadedMessageCount = a1.loadedMessageCount}
            end)),
        },
    }),
    ScreenExit = Telemetry.new({
        name = "conversationScreenExit",
        description = "",
        lastUpdated = {2026, 11, 4},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatConversation.Exit",
                function(a1) -- Line: 59; types: a1: table
                    return {conversationExitType = a1.conversationExitType}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 69; types: a1: table
                return {
                    conversationExitType = a1.conversationExitType,
                    loadedMessageCount = a1.loadedMessageCount,
                }
            end)),
        },
    }),
    ConversationInfoBtnClicked = Telemetry.new({
        name = "conversationInfoBtnClicked",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.Button.Info"),
            EVENT_INGEST_NO_EMITTED_INFO,
        },
    }),
    ConversationMessageSent = Telemetry.new({
        name = "conversationMessageSent",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatConversation.Message.Sent",
                function(a1) -- Line: 92; types: a1: table
                    return {messageSentResult = a1.messageSentResult}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 105; types: a1: table
                return {
                    messageSentResult = a1.messageSentResult,
                    messageId = a1.messageId,
                    recipientIds = a1.recipientIds,
                    targetMessageId = a1.targetMessageId,
                    targetMessageSenderId = a1.targetMessageSenderId,
                    targetMessageSentAt = a1.targetMessageSentAt,
                    targetMessageLength = a1.targetMessageLength,
                }
            end)),
        },
    }),
    ConversationMoreMenuBtnClicked = Telemetry.new({
        name = "conversationMoreMenuBtnClicked",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatConversation.Button.MoreMenu",
                function(a1) -- Line: 131; types: a1: table
                    return {action = a1.action}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 139; types: a1: table
                return {action = a1.action}
            end)),
        },
    }),
    ConversationSendBtnClicked = Telemetry.new({
        name = "conversationSendBtnClicked",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatConversation.Button.Send",
                function(a1) -- Line: 152; types: a1: table
                    return {sendBtnClickResult = a1.sendBtnClickResult}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 159; types: a1: table
                return {sendBtnClickResult = a1.sendBtnClickResult}
            end)),
        },
    }),
    ConversationMessagePressed = Telemetry.new({
        name = "chatMessagePressed",
        description = "",
        lastUpdated = {2025, 9, 9},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.Message.Pressed"),
            (targetMessageFormatFunction()),
        },
    }),
    ConversationMessageLongPressed = Telemetry.new({
        name = "chatMessageLongPressed",
        description = "",
        lastUpdated = {2025, 9, 9},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.Message.LongPressed"),
            (targetMessageFormatFunction()),
        },
    }),
    ConversationMessageSwiped = Telemetry.new({
        name = "chatMessageSwiped",
        description = "",
        lastUpdated = {2025, 11, 25},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.Message.Swiped"),
            (targetMessageFormatFunction()),
        },
    }),
    ConversationMessageReplyIconImpression = Telemetry.new({
        name = "chatMessageReplyIconImpression",
        description = "",
        lastUpdated = {2025, 9, 9},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.Message.ReplyIcon.Impression"),
            (targetMessageFormatFunction()),
        },
    }),
    ConversationMessageReplyIconClicked = Telemetry.new({
        name = "chatMessageReplyIconClicked",
        description = "",
        lastUpdated = {2025, 9, 9},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.Message.ReplyIcon.Clicked"),
            (targetMessageFormatFunction()),
        },
    }),
    ConversationMessageOpenMenuIconClicked = if not FFlagAppChatEnableMessageContextMenu then
        nil
    else
        Telemetry.new({
            name = "chatMessageOpenMenuIconClicked",
            description = "",
            lastUpdated = {2025, 9, 9},
            backendsList = {
                namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.Message.OpenMenuIcon.Clicked"),
                (targetMessageFormatFunction()),
            },
        }),
    ConversationInputBarReplyComposeRendered = Telemetry.new({
        name = "chatInputBarReplyComposeRendered",
        description = "",
        lastUpdated = {2025, 9, 17},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.ReplyComposeBar.Rendered"),
            (targetMessageFormatFunction()),
        },
    }),
    ConversationInputBarReplyComposeCancelBtnActivated = Telemetry.new({
        name = "chatInputBarReplyComposeCancelBtnActivated",
        description = "",
        lastUpdated = {2025, 9, 17},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.ReplyComposeBar.Button.Cancel"),
            (targetMessageFormatFunction()),
        },
    }),
    ConversationMessageFtuxTooltipImpression = Telemetry.new({
        name = "chatMessageFtuxTooltipImpression",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatConversation.Message.FtuxTooltip.Impression",
                function(a1) -- Line: 247; types: a1: table
                    return {tooltipVariant = a1.tooltipVariant}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 255; types: a1: table
                return {tooltipVariant = a1.tooltipVariant}
            end)),
        },
    }),
    ConversationMessageFtuxTooltipDismissed = Telemetry.new({
        name = "chatMessageFtuxTooltipDismissed",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatConversation.Message.FtuxTooltip.Dismissed",
                function(a1) -- Line: 271; types: a1: table
                    return {tooltipVariant = a1.tooltipVariant}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 279; types: a1: table
                return {tooltipVariant = a1.tooltipVariant}
            end)),
        },
    }),
    FriendsChatReaction = Telemetry.new({
        name = "FriendsChatReaction",
        description = "A reaction bar or who-reacted list showing, or a reaction being sent, removed or clicked.",
        lastUpdated = {2026, 11, 24},
        backendsList = {
            namedCounterConfigurationAndFormat(
                "AppChat.ChatConversation.Reaction",
                function(a1) -- Line: 295
                    return {event_type = a1.event_type, component = a1.component}
                end
            ),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 303
                return {
                    event_id = a1.event_id,
                    event_type = a1.event_type,
                    component = a1.component,
                    emoji_id = a1.emoji_id,
                    message_id = a1.message_id,
                    message_sender_user_id = a1.message_sender_user_id,
                    is_locked = a1.is_locked,
                    recipient_ids = a1.recipient_ids,
                    extra_json = a1.extra_json,
                }
            end)),
        },
    }),
    GameCardThumbnailClicked = Telemetry.new({
        name = "gameCardThumbnailClicked",
        description = "",
        lastUpdated = {2025, 11, 18},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.GameCard.Thumbnail.Clicked"),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 325; types: a1: table
                return {universeId = a1.universeId, placeId = a1.placeId}
            end)),
        },
    }),
    GameCardPlayButtonClicked = Telemetry.new({
        name = "gameCardPlayButtonClicked",
        description = "",
        lastUpdated = {2025, 11, 18},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.GameCard.Button.Play"),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 342; types: a1: table
                return {universeId = a1.universeId, placeId = a1.placeId}
            end)),
        },
    }),
    GameCardMetadataClicked = Telemetry.new({
        name = "gameCardMetadataClicked",
        description = "",
        lastUpdated = {2025, 11, 19},
        backendsList = {
            namedCounterConfigurationNoEmittedInfo("AppChat.ChatConversation.GameCard.Metadata.Clicked"),
            (DefaultTelemetryEvents.eventIngestWithFormatFunction(function(a1) -- Line: 359; types: a1: table
                return {universeId = a1.universeId, placeId = a1.placeId}
            end)),
        },
    }),
}