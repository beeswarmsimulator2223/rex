-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.requestPushNotificationPermission
-- Decompile time: 9.90 ms

local AppStorageService = game:GetService("AppStorageService")
local Parent = script.Parent.Parent
local default = require(Parent.PermissionsProtocol).PermissionsProtocol.default
local Promise = require(Parent.Promise)
local FFlagPushPermissionRequestOpensAndroidSettings = require(Parent.SharedFlags).FFlagPushPermissionRequestOpensAndroidSettings
local NotificationsUpsellConstants = require(script.Parent.NotificationsUpsellConstants)
local PushNotificationsUpsellUtils = require(script.Parent.Util.PushNotificationsUpsellUtils)
local pushPermissionRequestEnvironment = require(script.Parent.Util.pushPermissionRequestEnvironment)

local function requestOsPrompt()
    -- Line: 19
    -- upvalues: default (val), PushNotificationsUpsellUtils (val), AppStorageService (val)
    -- upvalues: NotificationsUpsellConstants (val)
    return (default:requestPermissions({default.Permissions.POST_NOTIFICATIONS})):andThen(function(a1)
        -- Line: 22
        -- upvalues: PushNotificationsUpsellUtils (upval), AppStorageService (upval)
        -- upvalues: NotificationsUpsellConstants (upval)
        PushNotificationsUpsellUtils.setPushSysUpsellPromptTimestamp(AppStorageService, os.time())
        PushNotificationsUpsellUtils.incrementPushUpsellPromptedCount(AppStorageService, NotificationsUpsellConstants.LocalStorageKeys.PromptShownCount)

        return a1
    end)
end

local function settleWithin(a1)
    -- Line: 34
    -- upvalues: Promise (val), pushPermissionRequestEnvironment (val)
    -- types: a1: function
    return Promise.new(function(a1_2)
        -- Line: 35
        -- upvalues: Promise (upval), a1 (val), pushPermissionRequestEnvironment (upval)
        (Promise.try(a1)):andThen(
            a1_2,
            function() -- Line: 36; upvalues: a1_2 (val)
                a1_2(nil)
            end
        )

        task.delay(pushPermissionRequestEnvironment.statusReadTimeoutSeconds, a1_2, nil)
    end)
end

local function isHidden(a1) -- Line: 43; upvalues: default (val)
    local v1 = false

    if typeof(a1) == "table" then
        v1 = a1.upsellStatus == default.UpsellStatus.HIDE
    end

    return v1
end

local function shouldOpenSettings()
    -- Line: 49
    -- upvalues: pushPermissionRequestEnvironment (val), Promise (val), default (val), settleWithin (val)
    local success, err = pcall(pushPermissionRequestEnvironment.getPlatform)

    if success and err == Enum.Platform.Android then
        local success_2, err_2 = pcall(default.isOpenNotificationSettingsSupported)

        if success_2 and err_2 == true then
            local u11 = {}
            u11[1] = default.Permissions.POST_NOTIFICATIONS
            local all = Promise.all
            local v1 = {}

            local function u18() -- Line: 61; upvalues: default (upval)
                return default:getPushNotificationsEnabled()
            end

            local v2 = Promise.new(function(a1)
                -- Line: 35
                -- upvalues: Promise (upval), u18 (val), pushPermissionRequestEnvironment (upval)
                (Promise.try(u18)):andThen(
                    a1,
                    function() -- Line: 36; upvalues: a1 (val)
                        a1(nil)
                    end
                )

                task.delay(pushPermissionRequestEnvironment.statusReadTimeoutSeconds, a1, nil)
            end)

            local function u24() -- Line: 64; upvalues: default (upval), u11 (val)
                return default:shouldShowUpsell(u11)
            end

            local v3 = Promise.new(function(a1)
                -- Line: 35
                -- upvalues: Promise (upval), u24 (val), pushPermissionRequestEnvironment (upval)
                (Promise.try(u24)):andThen(
                    a1,
                    function() -- Line: 36; upvalues: a1 (val)
                        a1(nil)
                    end
                )

                task.delay(pushPermissionRequestEnvironment.statusReadTimeoutSeconds, a1, nil)
            end)
            v1[1] = v2
            v1[2] = v3
            v1[3] = settleWithin(function() -- Line: 67; upvalues: default (upval), u11 (val)
                return default:shouldShowRationale(u11)
            end)

            return (all(v1)):andThen(function(a1) -- Line: 70; upvalues: default (upval)
                local v1 = a1[1]
                local v2 = false

                if typeof(v1) == "table" then
                    v2 = false

                    if v1.enabled == false then
                        local v3 = a1[2]
                        v2 = false

                        if typeof(v3) == "table" then
                            v2 = v3.upsellStatus == default.UpsellStatus.HIDE
                        end

                        if v2 then
                            v3 = a1[3]
                            v2 = false

                            if typeof(v3) == "table" then
                                v2 = v3.upsellStatus == default.UpsellStatus.HIDE
                            end
                        end
                    end
                end

                return v2
            end)
        end

        return Promise.resolve(false)
    end

    return Promise.resolve(false)
end

local function openNotificationSettings() -- Line: 79; upvalues: default (val), Promise (val)
    local OpenSettingsStatus = default.OpenSettingsStatus
    return (default:openNotificationSettings()):andThen(function(a1)
        -- Line: 81
        -- upvalues: OpenSettingsStatus (val), Promise (upval)
        local status = if typeof(a1) ~= "table" then
            OpenSettingsStatus.FAILED
        else
            if a1.status == nil then OpenSettingsStatus.FAILED else a1.status

        if status == OpenSettingsStatus.FAILED then
            return Promise.reject({openSettingsStatus = status})
        end

        return {openSettingsStatus = status}
    end)
end

return function(a1)
    -- Line: 99
    -- upvalues: FFlagPushPermissionRequestOpensAndroidSettings (val), shouldOpenSettings (val)
    -- upvalues: openNotificationSettings (val), requestOsPrompt (val)
    -- types: a1: table?
    if FFlagPushPermissionRequestOpensAndroidSettings and a1 ~= nil and a1.allowOpenSettings == true then
        return (shouldOpenSettings()):andThen(function(a1)
            -- Line: 101
            -- upvalues: openNotificationSettings (upval), requestOsPrompt (upval)
            if a1 then
                return openNotificationSettings()
            end

            return requestOsPrompt()
        end)
    end

    return requestOsPrompt()
end