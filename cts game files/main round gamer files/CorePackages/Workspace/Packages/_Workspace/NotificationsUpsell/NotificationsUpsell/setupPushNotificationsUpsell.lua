-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.setupPushNotificationsUpsell
-- Decompile time: 27.69 ms

local LocalizationService = game:GetService("LocalizationService")
local AppStorageService = game:GetService("AppStorageService")
local Parent = script.Parent.Parent
local NotificationModalsManager = require(Parent.NotificationModalsManager)
local default = require(Parent.PermissionsProtocol).PermissionsProtocol.default
local default_2 = require(Parent.LoggingProtocol).default
local Localization = require(Parent.RobloxAppLocales).Localization
local sendEventDeferred = require(Parent.NotificationsCommon).sendEventDeferred
local PushNotificationsUpsellModal = require(script.Parent.Components.PushNotificationsUpsellModal)
local NotificationsUpsellConstants = require(script.Parent.NotificationsUpsellConstants)
local ModalEventConstants = require(script.Parent.Analytics.ModalEventConstants)
local PushUpsellEventName = require(script.Parent.Analytics.RobloxTelemetryConfigs.PushUpsellEventName)
local PushNotificationsUpsellUtils = require(script.Parent.Util.PushNotificationsUpsellUtils)
local mergeEventFields = require(script.Parent.Util.mergeEventFields)
local Promise = require(Parent.Promise)
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local FIntPushUpsellCooldownPeriod = require(script.Parent.Flags.FIntPushUpsellCooldownPeriod)
local FIntPushUpsellMaxPromptCount = require(script.Parent.Flags.FIntPushUpsellMaxPromptCount)
local FIntPushUpsellChatCooldownPeriod = require(script.Parent.Flags.FIntPushUpsellChatCooldownPeriod)
local FIntPushUpsellChatMaxPromptCount = require(script.Parent.Flags.FIntPushUpsellChatMaxPromptCount)
local GetFFlagEnablePushNotificationsUpsellModal = require(Parent.SharedFlags).GetFFlagEnablePushNotificationsUpsellModal
local GetFFlagLuaAppPushUpsellDeprecateOldEvents = require(Parent.SharedFlags).GetFFlagLuaAppPushUpsellDeprecateOldEvents
local FFlagNotificationsUpsellUseRequestPushPermissionHelper = require(Parent.SharedFlags).FFlagNotificationsUpsellUseRequestPushPermissionHelper
local requestPushNotificationPermission = if not FFlagNotificationsUpsellUseRequestPushPermissionHelper then
    nil
else
    require(script.Parent.requestPushNotificationPermission)
local FFlagPushNotificationsUpsellPassClientAttributesToPrompts = require(Parent.SharedFlags).FFlagPushNotificationsUpsellPassClientAttributesToPrompts
local u128 = game:DefineFastFlag("CacheShouldShowPushUpsellHideResponse", false)
local u134 = game:DefineFastInt("ShouldShowPushUpsellHideResponseCacheExpirationTime", 6)
local u135 = false
local u136 = 0
local u137 = nil

local function getPushNotificationPermissionUpsellStatus() -- Line: 49; upvalues: u137 (ref), default (val)
    if u137 ~= nil then
        return u137
    end

    local u16 = (default:shouldShowUpsell({default.Permissions.POST_NOTIFICATIONS})):andThen(
        function(a1) -- Line: 58
            return a1.upsellStatus or "UNKNOWN"
        end,
        function() -- Line: 60
            return "ERROR"
        end
    )
    u137 = u16

    u16:finally(function() -- Line: 64; upvalues: u137 (upval), u16 (ref)
        if u137 == u16 then
            u137 = nil
        end
    end)

    return u16
end

local function shouldShowUpsellHome(a1)
    -- Line: 73
    -- upvalues: u128 (val), u136 (ref), u134 (val), u135 (ref), Promise (val), PushNotificationsUpsellUtils (val)
    -- upvalues: AppStorageService (val), NotificationsUpsellConstants (val), FIntPushUpsellMaxPromptCount (val)
    -- upvalues: FIntPushUpsellCooldownPeriod (val), FFlagPushNotificationsUpsellPassClientAttributesToPrompts (val)
    -- upvalues: getPushNotificationPermissionUpsellStatus (val), default (val)
    -- types: a1: boolean?
    if u128 and (os.time() - u136) / 3600 < u134 and u135 then
        return Promise.resolve(false)
    end

    local v1 = PushNotificationsUpsellUtils.getPushUpsellPromptedCount(AppStorageService, NotificationsUpsellConstants.LocalStorageKeys.PromptShownCount)
    local v2 = if not a1 then
        PushNotificationsUpsellUtils.getPushSysUpsellPromptTimestamp(AppStorageService)
    else
        PushNotificationsUpsellUtils.getPushEduUpsellResponseTimestamp(AppStorageService)
    local v3 = false

    if v1 >= 0 and v2 >= 0 then
        local v4 = (os.time() - v2) / 86400
        local v5 = false

        if v1 < FIntPushUpsellMaxPromptCount then
            v5 = true

            if not (FIntPushUpsellCooldownPeriod <= v4) then
                v5 = v2 == 0
            end
        end

        v3 = v5
    end

    if not v3 then
        return Promise.resolve(false)
    end

    if FFlagPushNotificationsUpsellPassClientAttributesToPrompts then
        return (getPushNotificationPermissionUpsellStatus()):andThen(function(a1)
            -- Line: 104
            -- upvalues: Promise (upval), default (upval)
            return Promise.resolve(a1 == default.UpsellStatus.SHOW)
        end)
    end

    return (default:shouldShowUpsell({default.Permissions.POST_NOTIFICATIONS})):andThen(
        function(a1)
            -- Line: 111
            -- upvalues: default (upval), Promise (upval), u128 (upval), u135 (upval), u136 (upval)
            if a1.upsellStatus and a1.upsellStatus == default.UpsellStatus.SHOW then
                return Promise.resolve(true)
            end

            if u128 then
                u135 = true
                u136 = os.time()
            end

            return Promise.resolve(false)
        end,
        function(a1) -- Line: 123; upvalues: Promise (upval)
            return Promise.resolve(false)
        end
    )
end

local function userHasRespondedToPushUpsellChat()
    -- Line: 136
    -- upvalues: PushNotificationsUpsellUtils (val), AppStorageService (val), NotificationsUpsellConstants (val)
    -- upvalues: FIntPushUpsellChatMaxPromptCount (val)
    local v1 = PushNotificationsUpsellUtils.getPushUpsellPromptedCount(AppStorageService, NotificationsUpsellConstants.LocalStorageKeys.ChatPromptShownCount)
    local v2 = true

    if not (v1 < 0) then
        v2 = FIntPushUpsellChatMaxPromptCount <= v1
    end

    return v2
end

local function userHasRespondedToUpsellPromptLessThanCooldownPeriod()
    -- Line: 144
    -- upvalues: PushNotificationsUpsellUtils (val), AppStorageService (val), FIntPushUpsellChatCooldownPeriod (val)
    local v1 = PushNotificationsUpsellUtils.getPushSysUpsellPromptTimestamp(AppStorageService)
    local v2 = false

    if v1 >= 0 then
        v2 = (os.time() - v1) / 86400 < FIntPushUpsellChatCooldownPeriod
    end

    return v2
end

local function shouldShowRationale() -- Line: 150; upvalues: default (val), Promise (val)
    return ((default:shouldShowRationale({default.Permissions.POST_NOTIFICATIONS})):andThen(function(a1)
        -- Line: 154
        -- upvalues: Promise (upval), default (upval)
        return Promise.resolve(a1.upsellStatus == default.UpsellStatus.SHOW)
    end)):catch(function(a1) -- Line: 157; upvalues: Promise (upval)
        return Promise.resolve(false)
    end)
end

local function shouldShowUpsellChat(a1)
    -- Line: 162
    -- upvalues: PushNotificationsUpsellUtils (val), AppStorageService (val), NotificationsUpsellConstants (val)
    -- upvalues: FIntPushUpsellChatMaxPromptCount (val), FIntPushUpsellChatCooldownPeriod (val), Promise (val)
    -- upvalues: shouldShowRationale (val)
    -- types: a1: boolean?
    local v1 = PushNotificationsUpsellUtils.getPushUpsellPromptedCount(AppStorageService, NotificationsUpsellConstants.LocalStorageKeys.ChatPromptShownCount)
    local v2 = true

    if not (v1 < 0) then
        v2 = FIntPushUpsellChatMaxPromptCount <= v1
    end

    if not v2 then
        v1 = PushNotificationsUpsellUtils.getPushSysUpsellPromptTimestamp(AppStorageService)
        v2 = false

        if v1 >= 0 then
            v2 = (os.time() - v1) / 86400 < FIntPushUpsellChatCooldownPeriod
        end

        if not v2 then
            return ((shouldShowRationale()):andThen(function(a1) -- Line: 168; upvalues: Promise (upval)
                if a1 then
                    return (Promise.resolve(true))
                end

                return (Promise.resolve(false))
            end)):catch(function(a1) -- Line: 171; upvalues: Promise (upval)
                return Promise.resolve(false)
            end)
        end
    end

    return Promise.resolve(false)
end

return {
    OpenModal = function(a1, a2, a3, a4)
        -- Line: 194
        -- upvalues: GetFFlagEnablePushNotificationsUpsellModal (val), GetFFlagLuaAppPushUpsellDeprecateOldEvents (val)
        -- upvalues: sendEventDeferred (val), ModalEventConstants (val), default_2 (val), PushUpsellEventName (val)
        -- upvalues: mergeEventFields (val), NotificationModalsManager (val), NotificationsUpsellConstants (val)
        -- upvalues: PushNotificationsUpsellUtils (val), AppStorageService (val), PushNotificationsUpsellModal (val)
        -- upvalues: Localization (val), LocalizationService (val)
        -- upvalues: FFlagNotificationsUpsellUseRequestPushPermissionHelper (val)
        -- upvalues: requestPushNotificationPermission (val), default (val)
        -- types: a1: string, a2: boolean?, a3: string?, a4: table?
        local v1, v2, v3

        if not GetFFlagEnablePushNotificationsUpsellModal() then
            return
        end

        if not a2 then
            local v4

            if not GetFFlagLuaAppPushUpsellDeprecateOldEvents() then
                v4 = sendEventDeferred
                local ModalContextSysUpsell = ModalEventConstants.ModalContextSysUpsell
                local OptInPushEventName_2 = ModalEventConstants.OptInPushEventName
                local v5 = {}
                v5[ModalEventConstants.ActionType] = ModalEventConstants.Opened

                v4(ModalContextSysUpsell, OptInPushEventName_2, v5)
            end

            v4 = default_2
            v1 = PushUpsellEventName
            v2 = mergeEventFields
            v3 = {}
            v3[ModalEventConstants.ActionType] = ModalEventConstants.Opened
            v3[ModalEventConstants.EntryPoint] = a3 or ""
            v2 = v2(v3, a4)

            v4:logRobloxTelemetryEvent(
                v1,
                {},
                v2,
                ModalEventConstants.ModalContextSysUpsell
            )

            if FFlagNotificationsUpsellUseRequestPushPermissionHelper then
                (requestPushNotificationPermission()):andThen(
                    function()
                        -- Line: 284
                        -- upvalues: GetFFlagLuaAppPushUpsellDeprecateOldEvents (upval), sendEventDeferred (upval)
                        -- upvalues: ModalEventConstants (upval), default_2 (upval), PushUpsellEventName (upval)
                        -- upvalues: mergeEventFields (upval), a4 (val)
                        local v1

                        if not GetFFlagLuaAppPushUpsellDeprecateOldEvents() then
                            v1 = sendEventDeferred
                            local ModalContextSysUpsell = ModalEventConstants.ModalContextSysUpsell
                            local OptInPushEventName = ModalEventConstants.OptInPushEventName
                            local v2 = {}
                            v2[ModalEventConstants.ActionType] = ModalEventConstants.RequestSuccess

                            v1(ModalContextSysUpsell, OptInPushEventName, v2)
                        end

                        v1 = default_2
                        local v3 = PushUpsellEventName
                        local v4 = mergeEventFields
                        local v5 = {}
                        v5[ModalEventConstants.ActionType] = ModalEventConstants.RequestSuccess
                        v4 = v4(v5, a4)

                        v1:logRobloxTelemetryEvent(
                            v3,
                            {},
                            v4,
                            ModalEventConstants.ModalContextSysUpsell
                        )
                    end,
                    function()
                        -- Line: 303
                        -- upvalues: GetFFlagLuaAppPushUpsellDeprecateOldEvents (upval), sendEventDeferred (upval)
                        -- upvalues: ModalEventConstants (upval), default_2 (upval), PushUpsellEventName (upval)
                        -- upvalues: mergeEventFields (upval), a4 (val)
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
                        v4 = v4(v5, a4)

                        v1:logRobloxTelemetryEvent(
                            v3,
                            {},
                            v4,
                            ModalEventConstants.ModalContextSysUpsell
                        )
                    end
                )
                return
            end

            ;(default:requestPermissions({default.Permissions.POST_NOTIFICATIONS})):andThen(
                function(a1)
                    -- Line: 328
                    -- upvalues: PushNotificationsUpsellUtils (upval), AppStorageService (upval)
                    -- upvalues: NotificationsUpsellConstants (upval)
                    -- upvalues: GetFFlagLuaAppPushUpsellDeprecateOldEvents (upval), sendEventDeferred (upval)
                    -- upvalues: ModalEventConstants (upval), default_2 (upval), PushUpsellEventName (upval)
                    -- upvalues: mergeEventFields (upval), a4 (val)
                    local v1
                    PushNotificationsUpsellUtils.setPushSysUpsellPromptTimestamp(AppStorageService, os.time())
                    PushNotificationsUpsellUtils.incrementPushUpsellPromptedCount(AppStorageService, NotificationsUpsellConstants.LocalStorageKeys.PromptShownCount)

                    if not GetFFlagLuaAppPushUpsellDeprecateOldEvents() then
                        v1 = sendEventDeferred
                        local ModalContextSysUpsell = ModalEventConstants.ModalContextSysUpsell
                        local OptInPushEventName = ModalEventConstants.OptInPushEventName
                        local v2 = {}
                        v2[ModalEventConstants.ActionType] = ModalEventConstants.RequestSuccess

                        v1(ModalContextSysUpsell, OptInPushEventName, v2)
                    end

                    v1 = default_2
                    local v3 = PushUpsellEventName
                    local v4 = mergeEventFields
                    local v5 = {}
                    v5[ModalEventConstants.ActionType] = ModalEventConstants.RequestSuccess
                    v4 = v4(v5, a4)

                    v1:logRobloxTelemetryEvent(
                        v3,
                        {},
                        v4,
                        ModalEventConstants.ModalContextSysUpsell
                    )
                end,
                function(a1)
                    -- Line: 345
                    -- upvalues: GetFFlagLuaAppPushUpsellDeprecateOldEvents (upval), sendEventDeferred (upval)
                    -- upvalues: ModalEventConstants (upval), default_2 (upval), PushUpsellEventName (upval)
                    -- upvalues: mergeEventFields (upval), a4 (val)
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
                    v4 = v4(v5, a4)

                    v1:logRobloxTelemetryEvent(
                        v3,
                        {},
                        v4,
                        ModalEventConstants.ModalContextSysUpsell
                    )
                end
            )

            return
        end

        if not GetFFlagLuaAppPushUpsellDeprecateOldEvents() then
            v1 = sendEventDeferred
            local ModalContextPushEduUpsell = ModalEventConstants.ModalContextPushEduUpsell
            local OptInPushEventName = ModalEventConstants.OptInPushEventName
            v3 = {}
            v3[ModalEventConstants.ActionType] = ModalEventConstants.Opened

            v1(ModalContextPushEduUpsell, OptInPushEventName, v3)
        end

        v1 = default_2
        v2 = PushUpsellEventName
        local v6 = mergeEventFields
        local v7 = {}
        v7[ModalEventConstants.ActionType] = ModalEventConstants.Opened
        v7[ModalEventConstants.EntryPoint] = a3 or ""
        v6 = v6(v7, a4)

        v1:logRobloxTelemetryEvent(
            v2,
            {},
            v6,
            ModalEventConstants.ModalContextPushEduUpsell
        )

        if a1 == NotificationsUpsellConstants.ModalKey.PushUpsellHome then
            PushNotificationsUpsellUtils.incrementPushUpsellPromptedCount(AppStorageService, NotificationsUpsellConstants.LocalStorageKeys.PromptShownCount)
        elseif a1 == NotificationsUpsellConstants.ModalKey.PushUpsellChat then
            PushNotificationsUpsellUtils.incrementPushUpsellPromptedCount(AppStorageService, NotificationsUpsellConstants.LocalStorageKeys.ChatPromptShownCount)
        end

        NotificationModalsManager.OpenModal(
            a1,
            PushNotificationsUpsellModal,
            {
                DisableBackgroundDismiss = true,
                DisplayOrder = 2,
                CloseCallback = function()
                    -- Line: 205
                    -- upvalues: GetFFlagLuaAppPushUpsellDeprecateOldEvents (upval), sendEventDeferred (upval)
                    -- upvalues: ModalEventConstants (upval), default_2 (upval), PushUpsellEventName (upval)
                    -- upvalues: mergeEventFields (upval), a4 (val)
                    local v1

                    if not GetFFlagLuaAppPushUpsellDeprecateOldEvents() then
                        v1 = sendEventDeferred
                        local ModalContextPushEduUpsell = ModalEventConstants.ModalContextPushEduUpsell
                        local OptInPushEventName = ModalEventConstants.OptInPushEventName
                        local v2 = {}
                        v2[ModalEventConstants.ActionType] = ModalEventConstants.Closed

                        v1(ModalContextPushEduUpsell, OptInPushEventName, v2)
                    end

                    v1 = default_2
                    local v3 = PushUpsellEventName
                    local v4 = mergeEventFields
                    local v5 = {}
                    v5[ModalEventConstants.ActionType] = ModalEventConstants.Closed
                    v4 = v4(v5, a4)

                    v1:logRobloxTelemetryEvent(
                        v3,
                        {},
                        v4,
                        ModalEventConstants.ModalContextPushEduUpsell
                    )
                end,
                Props = {
                    CloseModal = function() -- Line: 222; upvalues: NotificationModalsManager (upval), a1 (val)
                        NotificationModalsManager.CloseModal(a1)
                    end,
                    TranslationKeys = NotificationsUpsellConstants.TranslationKeys[a1],
                    ExtraEventFields = a4,
                },
                Localization = Localization.new(LocalizationService.RobloxLocaleId),
            }
        )
    end,
    CloseModal = function(a1) -- Line: 361; upvalues: NotificationModalsManager (val); types: a1: string
        NotificationModalsManager.CloseModal(a1)
    end,
    ShouldShowUpsell = function(a1, a2)
        -- Line: 176
        -- upvalues: GetFFlagEnablePushNotificationsUpsellModal (val), Promise (val), getAppFeaturePolicies (val)
        -- upvalues: NotificationsUpsellConstants (val), shouldShowUpsellHome (val), shouldShowUpsellChat (val)
        -- types: a1: string, a2: boolean?
        if not GetFFlagEnablePushNotificationsUpsellModal() then
            return Promise.resolve(false)
        end

        local v1 = getAppFeaturePolicies()

        if v1.getNotificationsCanReceivePush() and v1.getPushNotificationsUpsell() then
            if a1 == NotificationsUpsellConstants.ModalKey.PushUpsellHome then
                return shouldShowUpsellHome(a2)
            end

            if a1 == NotificationsUpsellConstants.ModalKey.PushUpsellChat then
                return shouldShowUpsellChat(a2)
            end

            return
        end

        return Promise.resolve(false)
    end,
    GetPushNotificationPermissionUpsellStatus = if not FFlagPushNotificationsUpsellPassClientAttributesToPrompts then
        nil
    else
        getPushNotificationPermissionUpsellStatus,
}