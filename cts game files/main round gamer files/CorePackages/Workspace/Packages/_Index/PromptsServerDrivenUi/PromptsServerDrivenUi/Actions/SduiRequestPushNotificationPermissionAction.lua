-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PromptsServerDrivenUi.PromptsServerDrivenUi.Actions.SduiRequestPushNotificationPermissionAction
-- Decompile time: 2.79 ms

local Parent = script:FindFirstAncestor("PromptsServerDrivenUi").Parent
local requestPushNotificationPermission = require(Parent.NotificationsUpsell).requestPushNotificationPermission
local default = require(Parent.LoggingProtocol).default
local SduiErrorType = require(Parent.SduiCoreSystem).SduiErrors.SduiErrorType
local ModalEventConstants = require(Parent.NotificationsUpsell).ModalEventConstants
local PushUpsellEventConfig = require(Parent.NotificationsUpsell).PushUpsellEventConfig
local FFlagPushPermissionRequestOpensAndroidSettings = (require(Parent.SharedFlags)).FFlagPushPermissionRequestOpensAndroidSettings

local function getOpenSettingsStatus(a1) -- Line: 19
    if typeof(a1) == "table" and typeof(a1.openSettingsStatus) == "string" then
        return a1.openSettingsStatus
    end

    return nil
end

local function logRequestResult(a1, a2, a3)
    -- Line: 25
    -- upvalues: default (val), PushUpsellEventConfig (val), ModalEventConstants (val)
    -- types: a1: string, a2: string
    local openSettingsStatus_2

    if (if typeof(a3) ~= "table" then
        nil
    else
        if typeof(a3.openSettingsStatus) ~= "string" then nil else a3.openSettingsStatus)
        == nil then
        default:logRobloxTelemetryEvent(
            PushUpsellEventConfig,
            {},
            {
                [ModalEventConstants.ActionType] = a2,
                [ModalEventConstants.EntryPoint] = a1,
            },
            ModalEventConstants.ModalContextSysUpsell
        )
        return
    end

    local v1 = {}
    v1[ModalEventConstants.ActionType] = ModalEventConstants.SettingsOpened
    v1[ModalEventConstants.EntryPoint] = a1
    v1[ModalEventConstants.SettingsResult] = openSettingsStatus_2

    default:logRobloxTelemetryEvent(
        PushUpsellEventConfig,
        {},
        v1,
        ModalEventConstants.ModalContextSettingsUpsell
    )
end

return function(a1, a2, a3, a4)
    -- Line: 41
    -- upvalues: SduiErrorType (val), default (val), PushUpsellEventConfig (val), ModalEventConstants (val)
    -- upvalues: FFlagPushPermissionRequestOpensAndroidSettings (val), requestPushNotificationPermission (val)
    -- upvalues: logRequestResult (val)
    -- types: a4: userdata?
    local source = (a1 and a1.actionParams or {}).source

    if source ~= nil and type(source) ~= "string" then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = "RequestPushNotificationPermission",
                message = "Invalid source",
                propName = "source",
            },
            a3.appPage
        )
        return
    end

    local u22 = source or "SDUI"
    local v1 = default
    local v2 = PushUpsellEventConfig
    local v3 = {}
    v3[ModalEventConstants.ActionType] = ModalEventConstants.Opened
    v3[ModalEventConstants.EntryPoint] = u22

    v1:logRobloxTelemetryEvent(
        v2,
        {},
        v3,
        ModalEventConstants.ModalContextSysUpsell
    )

    if FFlagPushPermissionRequestOpensAndroidSettings then
        (requestPushNotificationPermission({allowOpenSettings = true})):andThen(
            function(a1) -- Line: 65; upvalues: logRequestResult (upval), u22 (val), ModalEventConstants (upval)
                logRequestResult(u22, ModalEventConstants.RequestSuccess, a1)
            end,
            function(a1) -- Line: 67; upvalues: logRequestResult (upval), u22 (val), ModalEventConstants (upval)
                logRequestResult(u22, ModalEventConstants.RequestFailed, a1)
            end
        )
        return
    end

    ;(requestPushNotificationPermission()):andThen(
        function() -- Line: 71; upvalues: default (upval), PushUpsellEventConfig (upval), ModalEventConstants (upval)
            local v1 = default
            local v2 = PushUpsellEventConfig
            local v3 = {}
            v3[ModalEventConstants.ActionType] = ModalEventConstants.RequestSuccess

            v1:logRobloxTelemetryEvent(
                v2,
                {},
                v3,
                ModalEventConstants.ModalContextSysUpsell
            )
        end,
        function() -- Line: 78; upvalues: default (upval), PushUpsellEventConfig (upval), ModalEventConstants (upval)
            local v1 = default
            local v2 = PushUpsellEventConfig
            local v3 = {}
            v3[ModalEventConstants.ActionType] = ModalEventConstants.RequestFailed

            v1:logRobloxTelemetryEvent(
                v2,
                {},
                v3,
                ModalEventConstants.ModalContextSysUpsell
            )
        end
    )
end