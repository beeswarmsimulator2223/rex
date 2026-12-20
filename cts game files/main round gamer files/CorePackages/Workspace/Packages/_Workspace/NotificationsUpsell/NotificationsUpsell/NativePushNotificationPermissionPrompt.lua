-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.NativePushNotificationPermissionPrompt
-- Decompile time: 3.76 ms

local Parent = script.Parent.Parent
local default = require(Parent.LoggingProtocol).default
local NotificationsCommon = require(Parent.NotificationsCommon)
local SharedFlags = require(Parent.SharedFlags)
local ModalEventConstants = require(script.Parent.Analytics.ModalEventConstants)
local PushUpsellEventName = require(script.Parent.Analytics.RobloxTelemetryConfigs.PushUpsellEventName)
local NotificationsUpsellConstants = require(script.Parent.NotificationsUpsellConstants)
local setupPushNotificationsUpsell = require(script.Parent.setupPushNotificationsUpsell)
local FFlagPushNotificationsUpsellHomePromptsExperiment = SharedFlags.FFlagPushNotificationsUpsellHomePromptsExperiment
local u37 = false

local function requestPermission()
    -- Line: 19
    -- upvalues: u37 (ref), NotificationsCommon (val), SharedFlags (val), default (val), PushUpsellEventName (val)
    -- upvalues: ModalEventConstants (val), setupPushNotificationsUpsell (val), NotificationsUpsellConstants (val)
    if u37 then
        return
    end

    u37 = true
    NotificationsCommon.ixpHelper.logUserLayerExposure(SharedFlags.FStringPushNotificationsUpsellHomePromptsExperimentLayer)

    local v1 = {}
    v1[ModalEventConstants.ActionType] = ModalEventConstants.ShouldRequest
    v1[ModalEventConstants.EntryPoint] = "Home"

    default:logRobloxTelemetryEvent(
        PushUpsellEventName,
        {},
        v1,
        ModalEventConstants.ModalContextSysUpsell
    )

    setupPushNotificationsUpsell.OpenModal(NotificationsUpsellConstants.ModalKey.PushUpsellHome, false, "Home")
end

return {
    isEnabled = function() -- Line: 14; upvalues: FFlagPushNotificationsUpsellHomePromptsExperiment (val), SharedFlags (val)
        return FFlagPushNotificationsUpsellHomePromptsExperiment
            and SharedFlags.FFlagNotificationsUpsellUseRequestPushPermissionHelper
    end,
    handlePromptsResponse = function(a1)
        -- Line: 35
        -- upvalues: FFlagPushNotificationsUpsellHomePromptsExperiment (val), SharedFlags (val), requestPermission (val)
        if FFlagPushNotificationsUpsellHomePromptsExperiment
            and SharedFlags.FFlagNotificationsUpsellUseRequestPushPermissionHelper
            and type(a1) == "table" then
            local custom_prompts = a1.custom_prompts

            if type(custom_prompts) == "table"
                and custom_prompts[SharedFlags.FStringPushNotificationsUpsellHomeCustomPromptName] ~= nil then
                requestPermission()
            end
        end
    end,
}