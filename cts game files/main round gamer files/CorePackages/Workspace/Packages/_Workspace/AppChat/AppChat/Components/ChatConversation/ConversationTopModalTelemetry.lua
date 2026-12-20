-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ConversationTopModalTelemetry
-- Decompile time: 1.31 ms

local AppChat = script:FindFirstAncestor("AppChat")
require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)

local ModalTelemetry = require(AppChat.Components.ModalTelemetry)

return {
    Events = {
        ModalRendered = ModalTelemetry.Events.modalRenderedWithSequence({
            modalSequence = ModalTelemetry.Enums.ModalSequence.ConversationTopModal,
            counterFormat = function(a1, a2) -- Line: 12
                return {modalVariant = a1.modalVariant}
            end,
            eventStreamFormat = function(a1, a2) -- Line: 17
                return {modalVariant = a1.modalVariant, modalContext = a1.modalContext}
            end,
        }),
        ModalAction = ModalTelemetry.Events.modalActionWithSequence({
            modalSequence = ModalTelemetry.Enums.ModalSequence.ConversationTopModal,
            counterFormat = function(a1, a2) -- Line: 26
                return {modalVariant = a1.modalVariant, action = a1.action}
            end,
            eventStreamFormat = function(a1, a2) -- Line: 35
                return {
                    modalVariant = a1.modalVariant,
                    action = a1.action,
                    modalContext = a1.modalContext,
                }
            end,
        }),
    },
}