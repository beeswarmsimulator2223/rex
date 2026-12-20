-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.Components.PushNotificationsUpsellModal
-- Decompile time: 20.69 ms

local AppStorageService = game:GetService("AppStorageService")
local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local UIBlox = require(Parent.UIBlox)
local default = require(Parent.PermissionsProtocol).PermissionsProtocol.default
local default_2 = require(Parent.LoggingProtocol).default
local useState = React.useState
local useCallback = React.useCallback
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local sendEventDeferred = require(Parent.NotificationsCommon).sendEventDeferred
local ModalEventConstants = require(script.Parent.Parent.Analytics.ModalEventConstants)
local PushUpsellEventName = require(script.Parent.Parent.Analytics.RobloxTelemetryConfigs.PushUpsellEventName)
local PushNotificationsUpsellUtils = require(script.Parent.Parent.Util.PushNotificationsUpsellUtils)
local mergeEventFields = require(script.Parent.Parent.Util.mergeEventFields)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local GetFFlagLuaAppPushUpsellDeprecateOldEvents = (require(Parent.SharedFlags)).GetFFlagLuaAppPushUpsellDeprecateOldEvents

return function(a1)
    -- Line: 28
    -- upvalues: useLocalization (val), useCallback (val), PushNotificationsUpsellUtils (val), AppStorageService (val)
    -- upvalues: GetFFlagLuaAppPushUpsellDeprecateOldEvents (val), sendEventDeferred (val), ModalEventConstants (val)
    -- upvalues: default_2 (val), PushUpsellEventName (val), mergeEventFields (val), default (val), useState (val)
    -- upvalues: React (val), ReactRoblox (val), InteractiveAlert (val), ButtonType (val)
    local u23
    local v1 = useLocalization(a1.TranslationKeys)
    local v2 = {a1.CloseModal, a1.ExtraEventFields}
    local v3 = useCallback(
        function()
            -- Line: 30
            -- upvalues: PushNotificationsUpsellUtils (upval), AppStorageService (upval)
            -- upvalues: GetFFlagLuaAppPushUpsellDeprecateOldEvents (upval), sendEventDeferred (upval)
            -- upvalues: ModalEventConstants (upval), default_2 (upval), PushUpsellEventName (upval)
            -- upvalues: mergeEventFields (upval), a1 (val)
            local v1
            PushNotificationsUpsellUtils.setPushEduUpsellResponse(AppStorageService, "Deny")
            PushNotificationsUpsellUtils.setPushEduUpsellResponseTimestamp(AppStorageService, os.time())

            if not GetFFlagLuaAppPushUpsellDeprecateOldEvents() then
                v1 = sendEventDeferred
                local ModalContextPushEduUpsell = ModalEventConstants.ModalContextPushEduUpsell
                local OptInPushEventName = ModalEventConstants.OptInPushEventName
                local v2 = {}
                v2[ModalEventConstants.ActionType] = ModalEventConstants.Clicked
                v2[ModalEventConstants.Button] = ModalEventConstants.Cancel

                v1(ModalContextPushEduUpsell, OptInPushEventName, v2)
            end

            v1 = default_2
            local v3 = PushUpsellEventName
            local v4 = mergeEventFields
            local v5 = {}
            v5[ModalEventConstants.ActionType] = ModalEventConstants.Clicked
            v5[ModalEventConstants.Button] = ModalEventConstants.Cancel
            v4 = v4(v5, a1.ExtraEventFields)

            v1:logRobloxTelemetryEvent(
                v3,
                {},
                v4,
                ModalEventConstants.ModalContextPushEduUpsell
            )

            a1.CloseModal()
        end,
        v2
    )
    local v4 = {a1.CloseModal, a1.ExtraEventFields, v1}
    local v5 = useCallback(
        function()
            -- Line: 53
            -- upvalues: GetFFlagLuaAppPushUpsellDeprecateOldEvents (upval), sendEventDeferred (upval)
            -- upvalues: ModalEventConstants (upval), default_2 (upval), PushUpsellEventName (upval)
            -- upvalues: mergeEventFields (upval), a1 (val), PushNotificationsUpsellUtils (upval)
            -- upvalues: AppStorageService (upval), default (upval)
            local v1

            if not GetFFlagLuaAppPushUpsellDeprecateOldEvents() then
                v1 = sendEventDeferred
                local ModalContextPushEduUpsell = ModalEventConstants.ModalContextPushEduUpsell
                local OptInPushEventName = ModalEventConstants.OptInPushEventName
                local v2 = {}
                v2[ModalEventConstants.ActionType] = ModalEventConstants.Clicked
                v2[ModalEventConstants.Button] = ModalEventConstants.Confirm

                v1(ModalContextPushEduUpsell, OptInPushEventName, v2)
            end

            v1 = default_2
            local v3 = PushUpsellEventName
            local v4 = mergeEventFields
            local v5 = {}
            v5[ModalEventConstants.ActionType] = ModalEventConstants.Clicked
            v5[ModalEventConstants.Button] = ModalEventConstants.Confirm
            v4 = v4(v5, a1.ExtraEventFields)

            v1:logRobloxTelemetryEvent(
                v3,
                {},
                v4,
                ModalEventConstants.ModalContextPushEduUpsell
            )

            PushNotificationsUpsellUtils.setPushEduUpsellResponse(AppStorageService, "Allow")
            PushNotificationsUpsellUtils.setPushEduUpsellResponseTimestamp(AppStorageService, os.time())

            v1 = default_2
            v3 = PushUpsellEventName
            v4 = mergeEventFields
            v5 = {}
            v5[ModalEventConstants.ActionType] = ModalEventConstants.Opened
            v5[ModalEventConstants.EntryPoint] = "LuaPushUpsellModal"
            v4 = v4(v5, a1.ExtraEventFields)

            v1:logRobloxTelemetryEvent(
                v3,
                {},
                v4,
                ModalEventConstants.ModalContextSysUpsell
            )

            ;(default:requestPermissions({default.Permissions.POST_NOTIFICATIONS})):andThen(
                function(a1_2)
                    -- Line: 90
                    -- upvalues: PushNotificationsUpsellUtils (upval), AppStorageService (upval)
                    -- upvalues: GetFFlagLuaAppPushUpsellDeprecateOldEvents (upval), sendEventDeferred (upval)
                    -- upvalues: ModalEventConstants (upval), default_2 (upval), PushUpsellEventName (upval)
                    -- upvalues: mergeEventFields (upval), a1 (upval)
                    local v1
                    PushNotificationsUpsellUtils.setPushSysUpsellPromptTimestamp(AppStorageService, os.time())

                    if not GetFFlagLuaAppPushUpsellDeprecateOldEvents() then
                        v1 = sendEventDeferred
                        local ModalContextSysUpsell = ModalEventConstants.ModalContextSysUpsell
                        local OptInPushEventName = ModalEventConstants.OptInPushEventName
                        local v2 = {}
                        v2[ModalEventConstants.ActionType] = ModalEventConstants.Opened

                        v1(ModalContextSysUpsell, OptInPushEventName, v2)

                        v1 = sendEventDeferred
                        local ModalContextSysUpsell_2 = ModalEventConstants.ModalContextSysUpsell
                        local OptInPushEventName_2 = ModalEventConstants.OptInPushEventName
                        v2 = {}
                        v2[ModalEventConstants.ActionType] = ModalEventConstants.RequestSuccess

                        v1(ModalContextSysUpsell_2, OptInPushEventName_2, v2)
                    end

                    v1 = default_2
                    local v3 = PushUpsellEventName
                    local v4 = mergeEventFields
                    local v5 = {}
                    v5[ModalEventConstants.ActionType] = ModalEventConstants.RequestSuccess
                    v4 = v4(v5, a1.ExtraEventFields)

                    v1:logRobloxTelemetryEvent(
                        v3,
                        {},
                        v4,
                        ModalEventConstants.ModalContextSysUpsell
                    )
                end,
                function(a1_2)
                    -- Line: 117
                    -- upvalues: GetFFlagLuaAppPushUpsellDeprecateOldEvents (upval), sendEventDeferred (upval)
                    -- upvalues: ModalEventConstants (upval), default_2 (upval), PushUpsellEventName (upval)
                    -- upvalues: mergeEventFields (upval), a1 (upval)
                    local v1

                    if not GetFFlagLuaAppPushUpsellDeprecateOldEvents() then
                        v1 = sendEventDeferred
                        local ModalContextSysUpsell = ModalEventConstants.ModalContextSysUpsell
                        local OptInPushEventName = ModalEventConstants.OptInPushEventName
                        local v2 = {}
                        v2[ModalEventConstants.ActionType] = ModalEventConstants.RequestFailed

                        v1(ModalContextSysUpsell, OptInPushEventName, v2)
                    end

                    v1 = default_2
                    local v3 = PushUpsellEventName
                    local v4 = mergeEventFields
                    local v5 = {}
                    v5[ModalEventConstants.ActionType] = ModalEventConstants.RequestFailed
                    v4 = v4(v5, a1.ExtraEventFields)

                    v1:logRobloxTelemetryEvent(
                        v3,
                        {},
                        v4,
                        ModalEventConstants.ModalContextSysUpsell
                    )
                end
            )

            a1.CloseModal()
        end,
        v4
    )
    v2, u23 = useState(Vector2.new(800, 600))

    return React.createElement(
        "Frame",
        {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            [ReactRoblox.Change.AbsoluteSize] = useCallback(
                function(a1) -- Line: 147; upvalues: u23 (val)
                    u23(a1.AbsoluteSize)
                end,
                {u23}
            ),
        },
        {
            ConfirmationPrompt = React.createElement(
                InteractiveAlert,
                {
                    richText = true,
                    screenSize = v2,
                    title = v1.Heading,
                    bodyText = v1.Body,
                    buttonStackInfo = {
                        buttons = {
                            {
                                isDefaultChild = true,
                                props = {onActivated = v3, text = v1.CancelAction},
                            },
                            {
                                isDefaultChild = false,
                                buttonType = ButtonType.PrimarySystem,
                                props = {onActivated = v5, text = v1.ConfirmAction},
                            },
                        },
                    },
                }
            ),
        }
    )
end