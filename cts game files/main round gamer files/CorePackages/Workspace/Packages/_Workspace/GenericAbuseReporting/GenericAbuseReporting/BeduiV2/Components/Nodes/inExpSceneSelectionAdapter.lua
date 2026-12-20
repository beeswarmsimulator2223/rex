-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.inExpSceneSelectionAdapter
-- Decompile time: 1.11 ms

local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local MessageBusService = game:GetService("MessageBusService")
local SafetyService = game:GetService("SafetyService")
local MessageId = MessageBusService:GetMessageId("CaptureMode", "sceneSelectionExitReason")

return {
    start = function() -- Line: 8; upvalues: SafetyService (val), ExperienceStateCaptureService (val)
        SafetyService.IsCaptureModeForReport = true
        ExperienceStateCaptureService:ToggleCaptureMode()
    end,
    subscribeOnceToExitReason = function(a1) -- Line: 15; upvalues: MessageBusService (val), MessageId (val); types: a1: function
        return MessageBusService:Subscribe(MessageId, a1, true, false)
    end,
}