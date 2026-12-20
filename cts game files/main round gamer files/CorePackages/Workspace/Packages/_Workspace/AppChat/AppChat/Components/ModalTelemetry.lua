-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ModalTelemetry
-- Decompile time: 3.63 ms

local AppChat = script:FindFirstAncestor("AppChat")
require(AppChat.types)

local Parent = AppChat.Parent
require(Parent.SocialLuaAnalytics)
require(Parent.AppChatNetworking)

local Telemetry = require(AppChat.Telemetry.Telemetry)
local DefaultTelemetryEvents = require(AppChat.Telemetry.DefaultTelemetryEvents)
local namedCounterConfigurationAndFormat = DefaultTelemetryEvents.namedCounterConfigurationAndFormat
local eventIngestWithFormatFunction = DefaultTelemetryEvents.eventIngestWithFormatFunction
local Cryo = require(Parent.Cryo)
local v1 = {}

local function eventIngestWithModalFormatFunction(a1, a2)
    -- Line: 37
    -- upvalues: Cryo (val), eventIngestWithFormatFunction (val)
    -- types: a2: string
    return eventIngestWithFormatFunction(function(a1_2, a2_2)
        -- Line: 38
        -- upvalues: a1 (val), Cryo (upval), a2 (val)
        -- types: a1_2: table
        return Cryo.Dictionary.join(
            {modalSequence = a2},
            (a1(a1_2, a2_2))
        )
    end)
end

v1.Events = {
    modalRenderedWithSequence = function(a1)
        -- Line: 48
        -- upvalues: namedCounterConfigurationAndFormat (val), eventIngestWithModalFormatFunction (val), Telemetry (val)
        local v1 = {}
        local counterFormat = a1.counterFormat
        local eventStreamFormat = a1.eventStreamFormat

        if counterFormat then
            table.insert(v1, (namedCounterConfigurationAndFormat(("AppChat.Modal.%*.Rendered"):format(a1.modalSequence), counterFormat)))
        end

        if eventStreamFormat then
            table.insert(v1, (eventIngestWithModalFormatFunction(eventStreamFormat, a1.modalSequence)))
        end

        return (Telemetry.new({
            name = "appChatModalRendered",
            description = "",
            lastUpdated = {2025, 9, 8},
            backendsList = v1,
        }))
    end,
    modalActionWithSequence = function(a1)
        -- Line: 79
        -- upvalues: namedCounterConfigurationAndFormat (val), eventIngestWithModalFormatFunction (val), Telemetry (val)
        local v1 = {}
        local counterFormat = a1.counterFormat
        local eventStreamFormat = a1.eventStreamFormat

        if counterFormat then
            table.insert(v1, (namedCounterConfigurationAndFormat(("AppChat.Modal.%*.Action"):format(a1.modalSequence), counterFormat)))
        end

        if eventStreamFormat then
            table.insert(v1, (eventIngestWithModalFormatFunction(eventStreamFormat, a1.modalSequence)))
        end

        return (Telemetry.new({name = "appChatModalAction", description = "", lastUpdated = {2025, 9, 8}, backendsList = v1}))
    end,
    modalActionResultWithSequence = function(a1)
        -- Line: 113
        -- upvalues: namedCounterConfigurationAndFormat (val), eventIngestWithModalFormatFunction (val), Telemetry (val)
        local v1 = {}
        local counterFormat = a1.counterFormat
        local eventStreamFormat = a1.eventStreamFormat

        if counterFormat then
            table.insert(v1, (namedCounterConfigurationAndFormat(("AppChat.Modal.%*.ActionResult"):format(a1.modalSequence), counterFormat)))
        end

        if eventStreamFormat then
            table.insert(v1, (eventIngestWithModalFormatFunction(eventStreamFormat, a1.modalSequence)))
        end

        return (Telemetry.new({
            name = "appChatModalActionResult",
            description = "",
            lastUpdated = {2025, 9, 8},
            backendsList = v1,
        }))
    end,
}
v1.Enums = {
    ModalActions = {
        PrimaryCta = "primaryCta",
        SecondaryCta = "secondaryCta",
        Dismiss = "dismiss",
        InlineCta = "inlineCta",
    },
    ModalActionResults = {Success = "success", Failure = "failure"},
    ModalSequence = {
        ChatLandingModal = "ChatLandingModal",
        ConversationOverlay = "ConversationOverlay",
        ConversationTopModal = "ConversationTopModal",
        ConversationListOverlay = "ConversationListOverlay",
    },
}

return v1