-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.OSA.ConversationListOverlayTelemetry
-- Decompile time: 2.55 ms

local AppChat = script:FindFirstAncestor("AppChat")
require(AppChat.Telemetry.Layers.AppTelemetryLayer)

local ModalTelemetry = require(AppChat.Components.ModalTelemetry)

return {
    Events = {
        ModalRendered = ModalTelemetry.Events.modalRenderedWithSequence({
            modalSequence = ModalTelemetry.Enums.ModalSequence.ConversationListOverlay,
            counterFormat = function(a1, a2) -- Line: 12
                return {modalVariant = a1.modalVariant}
            end,
            eventStreamFormat = function(a1, a2) -- Line: 17
                return {
                    modalVariant = a1.modalVariant,
                    conversationId = a1.conversationId,
                    impressionId = a1.impressionId,
                }
            end,
        }),
        ModalAction = ModalTelemetry.Events.modalActionWithSequence({
            modalSequence = ModalTelemetry.Enums.ModalSequence.ConversationListOverlay,
            counterFormat = function(a1, a2) -- Line: 27
                return {modalVariant = a1.modalVariant, action = a1.action}
            end,
            eventStreamFormat = function(a1, a2) -- Line: 36
                return {
                    modalVariant = a1.modalVariant,
                    action = a1.action,
                    conversationId = a1.conversationId,
                    impressionId = a1.impressionId,
                }
            end,
        }),
        ModalActionResult = ModalTelemetry.Events.modalActionResultWithSequence({
            modalSequence = ModalTelemetry.Enums.ModalSequence.ConversationListOverlay,
            counterFormat = function(a1, a2) -- Line: 52
                return {
                    modalVariant = a1.modalVariant,
                    action = a1.action,
                    actionResult = a1.actionResult,
                }
            end,
            eventStreamFormat = function(a1, a2) -- Line: 65
                return {
                    modalVariant = a1.modalVariant,
                    action = a1.action,
                    actionResult = a1.actionResult,
                    conversationId = a1.conversationId,
                    impressionId = a1.impressionId,
                }
            end,
        }),
    },
}