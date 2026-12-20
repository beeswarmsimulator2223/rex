-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatLandingModal.ChatLandingModalTelemetry
-- Decompile time: 4.71 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)

require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)

local Telemetry = require(AppChat.Telemetry.Telemetry)
local ModalTelemetry = require(AppChat.Components.ModalTelemetry)
local DefaultTelemetryEvents = require(AppChat.Telemetry.DefaultTelemetryEvents)
local u26 = {}

local function eventIngestWithFormatFunction(a1)
    -- Line: 14
    -- upvalues: SocialLuaAnalytics (val), DefaultTelemetryEvents (val)
    -- types: a1: function
    return {
        type = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends.EventIngest,
        standardizedFields = DefaultTelemetryEvents.STANDARDIZED_FIELDS,
        format = a1,
    }
end

u26.Constants = {
    FaeModalShownField = "fae",
    ConfirmFaeBtn = "confirmFae",
    CancelFaeBtn = "cancelFae",
    EventStreamCtx = SocialLuaAnalytics.Analytics.Enums.Contexts.Party,
}
u26.Events = {
    FaeModalShown = Telemetry.new({
        name = "authModalShown",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            DefaultTelemetryEvents.namedCounterConfigurationNoEmittedInfo("AppChat.ChatLandingModal.FaeModal.Shown"),
            {
                type = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends.EventIngest,
                standardizedFields = DefaultTelemetryEvents.STANDARDIZED_FIELDS,
                format = function(a1, a2) -- Line: 38; upvalues: u26 (val); types: a1: table
                    return {
                        field = u26.Constants.FaeModalShownField,
                        os_time = os.time(),
                        os_clock = os.clock(),
                    }
                end,
            },
        },
        eventStreamCtx = u26.Constants.EventStreamCtx,
    }),
    TelemetryFaeButtonClick = Telemetry.new({
        name = "authButtonClick",
        description = "",
        lastUpdated = {2026, 1, 27},
        backendsList = {
            DefaultTelemetryEvents.namedCounterConfigurationAndFormat(
                "AppChat.ChatLandingModal.FaeButton.Click",
                function(a1) -- Line: 55; types: a1: table
                    return {btn = a1.btn}
                end
            ),
            {
                type = SocialLuaAnalytics.Analytics.Enums.SupportedTelemetryBackends.EventIngest,
                standardizedFields = DefaultTelemetryEvents.STANDARDIZED_FIELDS,
                format = function(a1, a2) -- Line: 65; types: a1: table
                    return {
                        state = a1.state,
                        btn = a1.btn,
                        os_time = os.time(),
                        os_clock = os.clock(),
                    }
                end,
            },
        },
        eventStreamCtx = u26.Constants.EventStreamCtx,
    }),
    ModalRendered = ModalTelemetry.Events.modalRenderedWithSequence({
        modalSequence = ModalTelemetry.Enums.ModalSequence.ChatLandingModal,
        counterFormat = function(a1, a2) -- Line: 82
            return {modalVariant = a1.modalVariant}
        end,
    }),
    ModalAction = ModalTelemetry.Events.modalActionWithSequence({
        modalSequence = ModalTelemetry.Enums.ModalSequence.ChatLandingModal,
        counterFormat = function(a1, a2) -- Line: 90
            return {modalVariant = a1.modalVariant, action = a1.action}
        end,
    }),
    ModalActionResult = ModalTelemetry.Events.modalActionResultWithSequence({
        modalSequence = ModalTelemetry.Enums.ModalSequence.ChatLandingModal,
        counterFormat = function(a1, a2) -- Line: 102
            return {
                modalVariant = a1.modalVariant,
                action = a1.action,
                actionResult = a1.actionResult,
            }
        end,
    }),
}

return u26