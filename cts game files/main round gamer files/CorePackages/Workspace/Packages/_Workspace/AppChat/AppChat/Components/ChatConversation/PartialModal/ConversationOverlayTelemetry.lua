-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PartialModal.ConversationOverlayTelemetry
-- Decompile time: 1.20 ms

local AppChat = script:FindFirstAncestor("AppChat")
require(AppChat.Telemetry.Layers.AppTelemetryLayer)

local ModalTelemetry = require(AppChat.Components.ModalTelemetry)

return {
    Events = {
        ModalRendered = ModalTelemetry.Events.modalRenderedWithSequence({
            modalSequence = ModalTelemetry.Enums.ModalSequence.ConversationOverlay,
            counterFormat = function(a1, a2) -- Line: 12
                return {modalVariant = a1.modalVariant}
            end,
        }),
        ModalAction = ModalTelemetry.Events.modalActionWithSequence({
            modalSequence = ModalTelemetry.Enums.ModalSequence.ConversationOverlay,
            counterFormat = function(a1, a2) -- Line: 20
                return {modalVariant = a1.modalVariant, action = a1.action}
            end,
        }),
        ModalActionResult = ModalTelemetry.Events.modalActionResultWithSequence({
            modalSequence = ModalTelemetry.Enums.ModalSequence.ConversationOverlay,
            counterFormat = function(a1, a2) -- Line: 32
                return {
                    modalVariant = a1.modalVariant,
                    action = a1.action,
                    actionResult = a1.actionResult,
                }
            end,
        }),
    },
}