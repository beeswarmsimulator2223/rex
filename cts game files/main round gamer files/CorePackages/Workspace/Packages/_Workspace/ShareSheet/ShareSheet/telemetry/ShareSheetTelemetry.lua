-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.telemetry.ShareSheetTelemetry
-- Decompile time: 9.82 ms

local TelemetryService = game:GetService("TelemetryService")
local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent

require(Parent.AppChat.GetExternalChatMessageSenderStore)

local LoggingProtocol = require(Parent.LoggingProtocol)
require(ShareSheet.Recipients.RecipientSource)

local getElapsedTimeMs = require(ShareSheet.getElapsedTimeMs)
local EventIngest = LoggingProtocol.TelemetryBackends.EventIngest
local v1 = game:DefineFastInt("ShareSheetTelemetryThrottleHundredthsPercent", 10000)
local u33 = {
    shareSheetOpened = {
        eventName = "shareSheetOpened",
        description = "Share sheet was opened",
        backends = {EventIngest},
        throttlingPercentage = v1,
        lastUpdated = {2025, 7, 22},
    },
}
u33.shareSheetLinkCopied = {
    eventName = "shareSheetLinkCopied",
    description = "Link was copied from share sheet",
    backends = {EventIngest},
    throttlingPercentage = v1,
    lastUpdated = {2025, 7, 22},
}
u33.shareSheetMessageSent = {
    eventName = "shareSheetMessageSent",
    description = "Message was sent from share sheet",
    backends = {EventIngest},
    throttlingPercentage = v1,
    lastUpdated = {2025, 7, 22},
}
u33.Lifecycle = {
    eventName = "shareSheetLifecycle",
    description = "Share sheet request lifecycle transitions",
    backends = {EventIngest},
    throttlingPercentage = v1,
    lastUpdated = {2026, 8, 3},
}
u33.Interaction = {
    eventName = "shareSheetInteraction",
    description = "User interactions within the share sheet",
    backends = {EventIngest},
    throttlingPercentage = v1,
    lastUpdated = {2026, 8, 3},
}
u33.MessageSendResult = {
    eventName = "shareSheetMessageSendResult",
    description = "Per-recipient share sheet message send results",
    backends = {EventIngest},
    throttlingPercentage = v1,
    lastUpdated = {2026, 9, 8},
}
local u76 = {
    Enum.TelemetryStandardizedField.AddPlaceId,
    Enum.TelemetryStandardizedField.AddUniverseId,
    Enum.TelemetryStandardizedField.AddPlaySessionId,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}
local u81 = {
    LifecycleType = {Open = "open", Close = "close"},
    CloseReason = {
        UserDismissed = "userDismissed",
        SendSuccess = "sendSuccess",
        Programmatic = "programmatic",
        Replaced = "replaced",
    },
    InteractionType = {
        CopyLink = "copyLink",
        NativeShare = "nativeShare",
        ConversationSelected = "conversationSelected",
        ConversationDeselected = "conversationDeselected",
        CustomMessageComposerFocused = "customMessageComposerFocused",
        CustomMessageSubmitted = "customMessageSubmitted",
        ViewMessage = "viewMessage",
    },
    ViewDestination = {Conversation = "conversation", ChatLanding = "chatLanding"},
}
local u86 = {eventName = "shareSheetOpened", description = "Count of share sheet requests opened"}
u86.backends = {LoggingProtocol.TelemetryBackends.Counter}
u86.throttlingPercentage = v1
u86.lastUpdated = {2026, 8, 3}
local u94 = {eventName = "shareSheetClosed", description = "Count of share sheet requests closed"}
u94.backends = {LoggingProtocol.TelemetryBackends.Counter}
u94.throttlingPercentage = v1
u94.lastUpdated = {2026, 8, 3}
local u102 = {eventName = "shareSheetInteraction", description = "Count of share sheet interactions"}
u102.backends = {LoggingProtocol.TelemetryBackends.Counter}
u102.throttlingPercentage = v1
u102.lastUpdated = {2026, 8, 3}
local u110 = {
    eventName = "shareSheetMessageSendResult",
    description = "Count of per-recipient share sheet message send results",
}
u110.backends = {LoggingProtocol.TelemetryBackends.Counter}
u110.throttlingPercentage = v1
u110.lastUpdated = {2026, 9, 8}
local u118 = {
    eventName = "shareSheetMessageSendResultDurationMs",
    description = "Duration in milliseconds from recipient send invocation to result",
}
u118.backends = {LoggingProtocol.TelemetryBackends.Stats}
u118.throttlingPercentage = v1
u118.lastUpdated = {2026, 9, 8}

function u81.logShareSheetOpened(a1)
    -- Line: 212
    -- upvalues: TelemetryService (val), u33 (val), u76 (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        u33.shareSheetOpened,
        {standardizedFields = u76, customFields = a1}
    )
end

function u81.logShareSheetLinkCopied(a1)
    -- Line: 219
    -- upvalues: TelemetryService (val), u33 (val), u76 (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        u33.shareSheetLinkCopied,
        {standardizedFields = u76, customFields = a1}
    )
end

function u81.logShareSheetMessageSent(a1)
    -- Line: 226
    -- upvalues: TelemetryService (val), u33 (val), u76 (val)
    -- types: a1: table
    TelemetryService:LogEvent(
        u33.shareSheetMessageSent,
        {standardizedFields = u76, customFields = a1}
    )
end

function u81.logLifecycle(a1)
    -- Line: 233
    -- upvalues: TelemetryService (val), u33 (val), u76 (val), u81 (val), u86 (val), u94 (val)
    TelemetryService:LogEvent(
        u33.Lifecycle,
        {standardizedFields = u76, customFields = a1}
    )

    TelemetryService:LogCounter(
        if a1.lifecycleType ~= u81.LifecycleType.Open then u94 else u86,
        {customFields = {context = a1.context, closeReason = a1.closeReason}},
        1
    )
end

function u81.logInteraction(a1) -- Line: 250; upvalues: TelemetryService (val), u33 (val), u76 (val), u102 (val)
    TelemetryService:LogEvent(
        u33.Interaction,
        {standardizedFields = u76, customFields = a1}
    )

    TelemetryService:LogCounter(
        u102,
        {customFields = {context = a1.context, interactionType = a1.interactionType}},
        1
    )
end

function u81.logMessageSendResult(a1)
    -- Line: 263
    -- upvalues: TelemetryService (val), u33 (val), u76 (val), u118 (val), u110 (val)
    TelemetryService:LogEvent(
        u33.MessageSendResult,
        {standardizedFields = u76, customFields = a1}
    )

    TelemetryService:LogStat(
        u118,
        {
            customFields = {
                context = a1.context,
                sendStatus = a1.sendStatus,
                hasCustomMessage = a1.hasCustomMessage,
            },
        },
        a1.durationMs
    )

    TelemetryService:LogCounter(
        u110,
        {
            customFields = {
                context = a1.context,
                sendStatus = a1.sendStatus,
                hasCustomMessage = a1.hasCustomMessage,
            },
        },
        1
    )
end

function u81.startMessageSendResult(a1) -- Line: 284; upvalues: u81 (val), getElapsedTimeMs (val)
    local u2 = os.clock()
    return function(a1_2) -- Line: 288; upvalues: u81 (upval), a1 (val), getElapsedTimeMs (upval), u2 (val)
        u81.logMessageSendResult({
            context = a1.context,
            recipientSource = a1.recipientSource,
            telemetryId = a1.telemetryId,
            requestedConversationId = a1.requestedConversationId,
            resolvedConversationId = a1_2.conversationId,
            sendStatus = a1_2.status,
            hasCustomMessage = a1.hasCustomMessage,
            durationMs = getElapsedTimeMs(u2),
        })
    end
end

return u81