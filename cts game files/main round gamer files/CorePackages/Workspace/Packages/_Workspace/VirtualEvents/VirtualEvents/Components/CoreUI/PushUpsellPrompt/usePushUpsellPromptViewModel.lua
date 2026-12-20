-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.CoreUI.PushUpsellPrompt.usePushUpsellPromptViewModel
-- Decompile time: 20.24 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Parent = VirtualEvents.Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local default = require(Parent.LoggingProtocol).default
local NotificationsUpsell = require(Parent.NotificationsUpsell)
local PermissionsProtocol = require(Parent.PermissionsProtocol).PermissionsProtocol
local MouseIconOverrideService = require(Parent.CoreScriptsCommon).MouseIconOverrideService
local useScreenSize = require(Parent.CoreScriptsRoactCommon).useScreenSize
local fetchInGameRsvpPushUpsell = require(VirtualEvents.Common.fetchInGameRsvpPushUpsell)

require(VirtualEvents.Common.InGameRsvpPushUpsellTypes)
require(script.Parent.PushUpsellPromptView)

local ModalEventConstants = NotificationsUpsell.ModalEventConstants
local PushUpsellEventConfig = NotificationsUpsell.PushUpsellEventConfig
local requestPushNotificationPermission = NotificationsUpsell.requestPushNotificationPermission
local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 31
    -- upvalues: useScreenSize (val), useLocalization (val), React (val), ModalEventConstants (val), default (val)
    -- upvalues: PushUpsellEventConfig (val), MouseIconOverrideService (val), fetchInGameRsvpPushUpsell (val)
    -- upvalues: PermissionsProtocol (val), requestPushNotificationPermission (val)
    -- types: a1: table
    local promptData = a1.promptData
    local closePrompt = a1.closePrompt
    local u5 = promptData.path == "Settings"
    local v1 = useScreenSize()
    local v2 = useLocalization({notNowButton = "Feature.VirtualEvents.NotNowButton"})
    local useCallback = React.useCallback
    local v3 = {promptData.eventId}
    local u17 = useCallback(
        function(a1, a2)
            -- Line: 43
            -- upvalues: ModalEventConstants (upval), promptData (val), default (upval), PushUpsellEventConfig (upval)
            -- types: a1: table, a2: string
            local v1 = table.clone(a1)
            v1[ModalEventConstants.EntryPoint] = ModalEventConstants.EntryPointInGameRsvp
            v1[ModalEventConstants.UniverseId] = (tostring(game.GameId))
            v1[ModalEventConstants.EventId] = promptData.eventId

            default:logRobloxTelemetryEvent(
                PushUpsellEventConfig,
                {},
                v1,
                a2
            )
        end,
        v3
    )

    React.useEffect(
        function() -- Line: 51; upvalues: MouseIconOverrideService (upval)
            MouseIconOverrideService.push("PushUpsellPromptOverride", Enum.OverrideMouseIconBehavior.ForceShow)
            return function() -- Line: 53; upvalues: MouseIconOverrideService (upval)
                MouseIconOverrideService.pop("PushUpsellPromptOverride")
            end
        end,
        {}
    )

    React.useEffect(
        function()
            -- Line: 60
            -- upvalues: fetchInGameRsvpPushUpsell (upval), promptData (val), u17 (val), ModalEventConstants (upval)
            fetchInGameRsvpPushUpsell.reportImpression(promptData.promptType)

            local v1 = {}
            v1[ModalEventConstants.ActionType] = ModalEventConstants.Opened

            u17(v1, ModalEventConstants.ModalContextPushEduUpsell)
        end,
        {}
    )

    local v4 = {closePrompt, u17, u5}
    local v5 = React.useCallback(
        function()
            -- Line: 68
            -- upvalues: closePrompt (val), u17 (val), ModalEventConstants (upval), u5 (val)
            -- upvalues: PermissionsProtocol (upval), requestPushNotificationPermission (upval)
            closePrompt()

            local v1 = u17
            local v2 = {}
            v2[ModalEventConstants.ActionType] = ModalEventConstants.Clicked
            v2[ModalEventConstants.Button] = ModalEventConstants.Confirm

            v1(v2, ModalEventConstants.ModalContextPushEduUpsell)

            if u5 then
                (PermissionsProtocol.default:openNotificationSettings()):andThen(
                    function(a1)
                        -- Line: 75
                        -- upvalues: u17 (upval), ModalEventConstants (upval), PermissionsProtocol (upval)
                        local status = if typeof(a1) ~= "table" then nil else a1.status
                        local v1 = u17
                        local v2 = {}
                        v2[ModalEventConstants.ActionType] = ModalEventConstants.SettingsOpened
                        local SettingsResult = ModalEventConstants.SettingsResult
                        v2[SettingsResult] = if typeof(status) ~= "string" then
                            PermissionsProtocol.OpenSettingsStatus.FAILED
                        else
                            status

                        v1(v2, ModalEventConstants.ModalContextSettingsUpsell)
                    end,
                    function()
                        -- Line: 83
                        -- upvalues: u17 (upval), ModalEventConstants (upval), PermissionsProtocol (upval)
                        local v1 = u17
                        local v2 = {}
                        v2[ModalEventConstants.ActionType] = ModalEventConstants.SettingsOpened
                        v2[ModalEventConstants.SettingsResult] = PermissionsProtocol.OpenSettingsStatus.FAILED

                        v1(v2, ModalEventConstants.ModalContextSettingsUpsell)
                    end
                )
                return
            end

            local function logRequestResult(a1, a2)
                -- Line: 92
                -- upvalues: u17 (upval), ModalEventConstants (upval)
                -- types: a1: string
                local openSettingsStatus

                if typeof(if typeof(a2) ~= "table" then nil else a2.openSettingsStatus) ~= "string" then
                    u17(
                        {[ModalEventConstants.ActionType] = a1},
                        ModalEventConstants.ModalContextSysUpsell
                    )
                    return
                end

                local v1 = u17
                local v2 = {}
                v2[ModalEventConstants.ActionType] = ModalEventConstants.SettingsOpened
                v2[ModalEventConstants.SettingsResult] = openSettingsStatus

                v1(v2, ModalEventConstants.ModalContextSettingsUpsell)
            end

            v2 = u17
            local v3 = {}
            v3[ModalEventConstants.ActionType] = ModalEventConstants.Opened

            v2(v3, ModalEventConstants.ModalContextSysUpsell)

            ;(requestPushNotificationPermission({allowOpenSettings = true})):andThen(
                function(a1) -- Line: 112; upvalues: logRequestResult (val), ModalEventConstants (upval)
                    logRequestResult(ModalEventConstants.RequestSuccess, a1)
                end,
                function(a1) -- Line: 114; upvalues: logRequestResult (val), ModalEventConstants (upval)
                    logRequestResult(ModalEventConstants.RequestFailed, a1)
                end
            )
        end,
        v4
    )
    local useCallback_3 = React.useCallback
    local v6 = {closePrompt, u17, promptData.promptType}
    v3 = useCallback_3(
        function()
            -- Line: 120
            -- upvalues: closePrompt (val), fetchInGameRsvpPushUpsell (upval), promptData (val), u17 (val)
            -- upvalues: ModalEventConstants (upval)
            closePrompt()
            fetchInGameRsvpPushUpsell.reportDismiss(promptData.promptType)

            local v1 = {}
            v1[ModalEventConstants.ActionType] = ModalEventConstants.Clicked
            v1[ModalEventConstants.Button] = ModalEventConstants.Cancel

            u17(v1, ModalEventConstants.ModalContextPushEduUpsell)
        end,
        v6
    )
    local translations = promptData.translations
    v6 = {
        title = translations.title,
        bodyText = translations.body,
        confirmText = translations.confirm,
    }
    local cancel = translations.cancel or v2.notNowButton
    v6.cancelText = cancel
    v6.screenSize = v1
    v6.onConfirm = v5
    v6.onCancel = v3

    return v6
end