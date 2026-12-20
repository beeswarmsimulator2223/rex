-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsUpsell.NotificationsUpsell.PushPermissionClientAttributes.buildPushPermissionClientAttributes
-- Decompile time: 11.30 ms

local UserInputService = game:GetService("UserInputService")
local NotificationsUpsell = script:FindFirstAncestor("NotificationsUpsell")
local Parent = NotificationsUpsell.Parent
local PermissionsProtocol_3 = (require(Parent.PermissionsProtocol)).PermissionsProtocol
local Promise = require(Parent.Promise)
local SystemInfoProtocol_3 = (require(Parent.SystemInfoProtocol)).SystemInfoProtocol
local FIntStreamPushPermissionClientAttributesTimeoutMs = require(NotificationsUpsell.Flags.FIntStreamPushPermissionClientAttributesTimeoutMs)
local u26 = {
    PERMISSION_STATUS = "pushNotificationPermissionStatus",
    UPSELL_STATUS = "pushNotificationUpsellStatus",
    RATIONALE_STATUS = "pushNotificationRationaleStatus",
    PUSH_NOTIFICATIONS_ENABLED = "pushNotificationsEnabled",
    CAN_OPEN_NOTIFICATION_SETTINGS = "canOpenNotificationSettings",
    ANDROID_SDK_LEVEL = "androidSdkLevel",
}
local u27 = {Keys = u26, UNKNOWN = "UNKNOWN"}

function u27._getPlatform() -- Line: 38; upvalues: UserInputService (val)
    return UserInputService:GetPlatform()
end

u27._permissionsProtocol = PermissionsProtocol_3
u27._systemInfoProtocol = SystemInfoProtocol_3

local function toAttributeValue(a1) -- Line: 44
    if typeof(a1) == "string" and a1 ~= "" then
        return a1
    end

    return "UNKNOWN"
end

local function getField(a1, a2) -- Line: 48; types: a2: string
    if typeof(a1) == "table" then
        return a1[a2]
    end

    return nil
end

local function getPlatform() -- Line: 52; upvalues: u27 (val)
    local success, err = pcall(u27._getPlatform)

    if success then
        return err
    end

    return nil
end

local function readCanOpenNotificationSettings() -- Line: 58; upvalues: u27 (val)
    local success, err = pcall(u27._permissionsProtocol.isOpenNotificationSettingsSupported)

    if not success then
        return "UNKNOWN"
    end

    if err == true then
        return "true"
    end

    return "false"
end

local function readAndroidSdkLevel() -- Line: 68; upvalues: u27 (val)
    local _systemInfoProtocol = u27._systemInfoProtocol
    local success, err = pcall(function() -- Line: 70; upvalues: _systemInfoProtocol (val)
        return _systemInfoProtocol.default:getSystemInfo({_systemInfoProtocol.InfoNames.SYSTEM_VERSION})
    end)
    local systemVersion = if not success then
        nil
    else
        if typeof(err) ~= "table" then nil else err.systemVersion

    if typeof(systemVersion) == "string" and systemVersion ~= "" then
        return systemVersion
    end

    return "UNKNOWN"
end

local function settleWithin(a1)
    -- Line: 79
    -- upvalues: Promise (val), FIntStreamPushPermissionClientAttributesTimeoutMs (val)
    -- types: a1: function
    return Promise.new(function(a1_2)
        -- Line: 80
        -- upvalues: Promise (upval), a1 (val), FIntStreamPushPermissionClientAttributesTimeoutMs (upval)
        (Promise.try(a1)):andThen(
            function(a1) -- Line: 81; upvalues: a1_2 (val)
                a1_2(if typeof(a1) ~= "string" then "UNKNOWN" else if a1 == "" then "UNKNOWN" else a1)
            end,
            function() -- Line: 83; upvalues: a1_2 (val)
                a1_2("UNKNOWN")
            end
        )

        task.delay(FIntStreamPushPermissionClientAttributesTimeoutMs / 1000, a1_2, "UNKNOWN")
    end)
end

function u27.build() -- Line: 103; upvalues: u27 (val), Promise (val), u26 (val), settleWithin (val)
    local v1, v2
    local success, err = pcall(u27._getPlatform)
    local v3 = (if not success then nil else err) == Enum.Platform.Android

    if v1 ~= Enum.Platform.IOS and not v3 then
        return Promise.resolve({})
    end

    local _permissionsProtocol = u27._permissionsProtocol
    local u20 = {_permissionsProtocol.Permissions.POST_NOTIFICATIONS}
    local success_2, err_2 = pcall(u27._permissionsProtocol.isOpenNotificationSettingsSupported)
    local u32 = {
        [u26.CAN_OPEN_NOTIFICATION_SETTINGS] = if success_2 then if err_2 ~= true then "false" else "true" else "UNKNOWN",
    }

    if v3 then
        local ANDROID_SDK_LEVEL = u26.ANDROID_SDK_LEVEL
        local _systemInfoProtocol = u27._systemInfoProtocol
        local success_3, err_3 = pcall(function() -- Line: 70; upvalues: _systemInfoProtocol (val)
            return _systemInfoProtocol.default:getSystemInfo({_systemInfoProtocol.InfoNames.SYSTEM_VERSION})
        end)
        local systemVersion = if not success_3 then
            nil
        else
            if typeof(err_3) ~= "table" then nil else err_3.systemVersion
        u32[ANDROID_SDK_LEVEL] = if typeof(systemVersion) ~= "string" then
            "UNKNOWN"
        else
            if systemVersion == "" then "UNKNOWN" else systemVersion
    end

    local u65 = {}
    local v4 = {
        key = u26.PERMISSION_STATUS,
        read = function() -- Line: 124; upvalues: _permissionsProtocol (val), u20 (val)
            return (_permissionsProtocol.default:hasPermissions(u20)):andThen(function(a1) -- Line: 125
                if typeof(a1) == "table" then
                    return a1.status
                end

                return nil
            end)
        end,
    }
    local v5 = {
        key = u26.UPSELL_STATUS,
        read = function() -- Line: 132; upvalues: _permissionsProtocol (val), u20 (val)
            return (_permissionsProtocol.default:shouldShowUpsell(u20)):andThen(function(a1) -- Line: 133
                if typeof(a1) == "table" then
                    return a1.upsellStatus
                end

                return nil
            end)
        end,
    }
    local v6 = {
        key = u26.RATIONALE_STATUS,
        read = function() -- Line: 140; upvalues: _permissionsProtocol (val), u20 (val)
            return (_permissionsProtocol.default:shouldShowRationale(u20)):andThen(function(a1) -- Line: 141
                if typeof(a1) == "table" then
                    return a1.upsellStatus
                end

                return nil
            end)
        end,
    }
    u65[1] = v4
    u65[2] = v5
    u65[3] = v6

    if v3 and v2 == "true" then
        table.insert(
            u65,
            {
                key = u26.PUSH_NOTIFICATIONS_ENABLED,
                read = function() -- Line: 151; upvalues: _permissionsProtocol (val)
                    return _permissionsProtocol.default:getPushNotificationsEnabled():andThen(function(a1) -- Line: 152
                        local enabled

                        if (if typeof(a1) ~= "table" then nil else a1.enabled) == true then
                            return "true"
                        end

                        if enabled == false then
                            return "false"
                        end

                        return nil
                    end)
                end,
            }
        )
    end

    v4 = {}

    for i, j in u65 do
        table.insert(v4, (settleWithin(j.read)))
    end

    return (Promise.all(v4)):andThen(function(a1) -- Line: 165; upvalues: u65 (val), u32 (val); types: a1: table
        for i, j in u65 do
            u32[j.key] = a1[i]
        end

        return u32
    end)
end

return u27