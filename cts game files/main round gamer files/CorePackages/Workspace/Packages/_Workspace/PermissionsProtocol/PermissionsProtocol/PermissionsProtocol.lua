-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PermissionsProtocol.PermissionsProtocol.PermissionsProtocol
-- Decompile time: 23.14 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local Promise = require(Parent.Promise)
local t = require(Parent.t)
local isVersionAtLeast = require(script.Parent.isVersionAtLeast)
local GetFFlagLuaEnableShowUpsellMethod = require(Parent.SharedFlags).GetFFlagLuaEnableShowUpsellMethod
local u37 = game:DefineFastFlag("ScopedSubscribersForPermissionsProtocol2", false)

require(script.Parent.PermissionsProtocolTypes)
game:DefineFastFlag("DebugRomarkAudioPermissionsBypass", false)
game:DefineFastFlag("EnableAndroidOpenNotificationSettings", false)
game:DefineFastString("AndroidOpenNotificationSettingsMinVersion", "")
game:DefineFastFlag("PermissionsProtocolNonStickyResponses", false)

local v1 = {
    CAMERA_ACCESS = "CAMERA_ACCESS",
    MICROPHONE_ACCESS = "MICROPHONE_ACCESS",
    LOCAL_NETWORK = "LOCAL_NETWORK",
    CONTACTS_ACCESS = "CONTACTS_ACCESS",
    WRITE_MEDIA_STORAGE = "WRITE_MEDIA_STORAGE",
    POST_NOTIFICATIONS = "POST_NOTIFICATIONS",
}
local v2 = {AUTHORIZED = "AUTHORIZED", DENIED = "DENIED", RESTRICTED = "RESTRICTED", UNSUPPORTED = "UNSUPPORTED"}
local v3 = {SHOW = "SHOW", HIDE = "HIDE", UNSUPPORTED = "UNSUPPORTED"}
local u70 = {
    OPENED_NOTIFICATION_SETTINGS = "OPENED_NOTIFICATION_SETTINGS",
    OPENED_APP_SETTINGS = "OPENED_APP_SETTINGS",
    FAILED = "FAILED",
}
local u75 = t.array(t.valueOf(v1))
local v4 = t.valueOf(v2)
local v5 = t.valueOf(v3)
local u82 = {
    _openNotificationSettingsTimeoutSeconds = 5,
    _getPushNotificationsEnabledTimeoutSeconds = 1,
    Permissions = v1,
    Status = v2,
    UpsellStatus = v3,
    OpenSettingsStatus = u70,
}
u82.PERMISSION_REQUEST_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "PermissionsRequest",
    validateParams = t.strictInterface({permissions = u75}),
}
u82.PERMISSION_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "PermissionsRequest",
    validateParams = t.strictInterface({status = v4, missingPermissions = u75}),
}
u82.HAS_PERMISSIONS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "HasPermissions",
    validateParams = t.strictInterface({permissions = u75}),
}
u82.HAS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "HasPermissions",
    validateParams = t.strictInterface({status = v4, missingPermissions = u75}),
}
u82.SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "SupportsPermissions",
    validateParams = t.strictInterface({includeStatus = t.literal(false)}),
}
u82.SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "SupportsPermissions",
    validateParams = t.strictInterface({permissions = u75}),
}
u82.SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "ShouldShowPermissionUpsell",
    validateParams = t.strictInterface({permissions = u75}),
}
u82.SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "ShouldShowPermissionUpsell",
    validateParams = t.strictInterface({hiddenUpsellPermissions = u75, upsellStatus = v5}),
}
u82.SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "ShouldShowRequestPermissionRationale",
    validateParams = t.strictInterface({permissions = u75}),
}
u82.SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "ShouldShowRequestPermissionRationale",
    validateParams = t.strictInterface({hiddenUpsellPermissions = u75, upsellStatus = v5}),
}
u82.OPEN_NOTIFICATION_SETTINGS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "OpenNotificationSettings",
    validateParams = t.strictInterface({permissions = u75}),
}
u82.OPEN_NOTIFICATION_SETTINGS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "OpenNotificationSettings",
    validateParams = t.strictInterface({status = t.valueOf(u70)}),
}
u82.GET_PUSH_NOTIFICATIONS_ENABLED_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "GetPushNotificationsEnabled",
    validateParams = t.strictInterface({permissions = u75}),
}
u82.GET_PUSH_NOTIFICATIONS_ENABLED_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {
    protocolName = "PermissionsProtocol",
    methodName = "GetPushNotificationsEnabled",
    validateParams = t.strictInterface({enabled = t.boolean}),
}

function u82._getPlatform() -- Line: 198; upvalues: UserInputService (val)
    return UserInputService:GetPlatform()
end

function u82._getVersion() -- Line: 201; upvalues: RunService (val)
    return RunService:GetRobloxVersion()
end

u82.__index = u82

local function getPermissionRequestTelemetryData(a1) -- Line: 209; upvalues: u82 (val)
    local v1 = {}

    for k, v in pairs(a1) do
        if v == u82.Permissions.CAMERA_ACCESS then
            v1.camera_access_requested = ""
        end

        if v == u82.Permissions.MICROPHONE_ACCESS then
            v1.microphone_access_requested = ""
        end

        if v == u82.Permissions.LOCAL_NETWORK then
            v1.local_network_requested = ""
        end

        if v == u82.Permissions.CONTACTS_ACCESS then
            v1.contacts_access_requested = ""
        end
    end

    return v1
end

local function createSequencedProtocolMethodCall(a1, a2, a3, a4, a5, a6)
    -- Line: 228
    -- upvalues: Promise (val), MessageBus (val)
    -- types: a1: table, a6: boolean?
    assert((a3.validateParams(a4)))

    local v1 = (a1[a2] or Promise.resolve()):finally(function()
        -- Line: 240
        -- upvalues: Promise (upval), MessageBus (upval), a2 (val), a6 (val), a3 (val), a4 (val), a5 (val)
        return Promise.new(function(a1)
            -- Line: 241
            -- upvalues: MessageBus (upval), a2 (upval), a6 (upval), a3 (upval), a4 (upval), a5 (upval)
            local u4 = MessageBus.Subscriber.new()
            local v1 = a6

            u4:subscribeProtocolMethodResponse(
                a2,
                function(a1_2) -- Line: 243; upvalues: u4 (val), a2 (upval), a1 (val)
                    u4:unsubscribeToProtocolMethodResponse(a2)
                    a1(a1_2)
                end,
                v1
            )

            MessageBus.publishProtocolMethodRequest(a3, a4, a5)
        end)
    end)
    a1[a2] = v1

    return v1
end

local function getResponseSticky() -- Line: 257
    if game:GetFastFlag("PermissionsProtocolNonStickyResponses") then
        return false
    end

    return nil
end

local function getPlatform() -- Line: 261; upvalues: u82 (val)
    local success, err = pcall(u82._getPlatform)

    if success then
        return err
    end

    return nil
end

local function isAndroidNotificationSettingsGateOpen() -- Line: 266; upvalues: isVersionAtLeast (val), u82 (val)
    return game:GetFastFlag("EnableAndroidOpenNotificationSettings")
        and isVersionAtLeast(u82._getVersion(), game:GetFastString("AndroidOpenNotificationSettingsMinVersion"))
end

local function callPushNotificationSettingsMethod(a1, a2, a3)
    -- Line: 276
    -- upvalues: u82 (val), getPermissionRequestTelemetryData (val), u37 (val), createSequencedProtocolMethodCall (val)
    -- upvalues: Promise (val), MessageBus (val)
    local v1 = {u82.Permissions.POST_NOTIFICATIONS}
    local v2 = {permissions = v1}
    local v3 = getPermissionRequestTelemetryData(v1)

    if u37 then
        return (createSequencedProtocolMethodCall(a1.activeCalls, a3, a2, v2, v3, false))
    end

    local v4 = Promise.new(function(a1_2, a2) -- Line: 298; upvalues: a1 (val), a3 (val)
        local v1 = a3
        a1.subscriber:subscribeProtocolMethodResponse(
            v1,
            function(a1_3) -- Line: 299; upvalues: a1 (upval), a3 (upval), a1_2 (val)
                local v1 = a3
                a1.subscriber:unsubscribeToProtocolMethodResponse(v1)
                a1_2(a1_3)
            end,
            false
        )
    end)
    MessageBus.publishProtocolMethodRequest(a2, v2, v3)

    return v4
end

function u82.new() -- Line: 308; upvalues: u37 (val), MessageBus (val), u82 (val)
    return (setmetatable(
        {
            activeCalls = if not u37 then nil else {},
            subscriber = if not u37 then MessageBus.Subscriber.new() else nil,
        },
        u82
    ))
end

function u82:hasPermissions(a2)
    -- Line: 326
    -- upvalues: u37 (val), createSequencedProtocolMethodCall (val), getPermissionRequestTelemetryData (val)
    -- upvalues: Promise (val), MessageBus (val)
    if u37 then
        return (createSequencedProtocolMethodCall(
            self.activeCalls,
            self.HAS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            self.HAS_PERMISSIONS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
            {permissions = a2},
            getPermissionRequestTelemetryData(a2),
            if not game:GetFastFlag("PermissionsProtocolNonStickyResponses") then nil else false
        ))
    end

    local v1 = Promise.new(function(a1, a2) -- Line: 335; upvalues: self (val)
        local HAS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = self.HAS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
        local subscriber = self.subscriber
        local v1 = if not game:GetFastFlag("PermissionsProtocolNonStickyResponses") then nil else false

        subscriber:subscribeProtocolMethodResponse(
            HAS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            function(a1_2)
                -- Line: 337
                -- upvalues: self (upval), HAS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR (val), a1 (val)
                self.subscriber:unsubscribeToProtocolMethodResponse(HAS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR)
                a1(a1_2)
            end,
            v1
        )
    end)
    MessageBus.publishProtocolMethodRequest(
        self.HAS_PERMISSIONS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
        {permissions = a2},
        (getPermissionRequestTelemetryData(a2))
    )

    return v1
end

function u82:requestPermissions(a2)
    -- Line: 357
    -- upvalues: u82 (val), Promise (val), u37 (val), createSequencedProtocolMethodCall (val)
    -- upvalues: getPermissionRequestTelemetryData (val), MessageBus (val)
    if game:GetFastFlag("DebugRomarkAudioPermissionsBypass") then
        return Promise.resolve({missingPermissions = {}, status = u82.Status.AUTHORIZED})
    end

    if u37 then
        return (createSequencedProtocolMethodCall(
            self.activeCalls,
            self.PERMISSION_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            self.PERMISSION_REQUEST_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
            {permissions = a2},
            getPermissionRequestTelemetryData(a2),
            if not game:GetFastFlag("PermissionsProtocolNonStickyResponses") then nil else false
        ))
    end

    local v1 = Promise.new(function(a1, a2) -- Line: 374; upvalues: self (val)
        local PERMISSION_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = self.PERMISSION_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
        local subscriber = self.subscriber
        local v1 = if not game:GetFastFlag("PermissionsProtocolNonStickyResponses") then nil else false

        subscriber:subscribeProtocolMethodResponse(
            PERMISSION_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            function(a1_2)
                -- Line: 376
                -- upvalues: self (upval), PERMISSION_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR (val), a1 (val)
                self.subscriber:unsubscribeToProtocolMethodResponse(PERMISSION_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR)
                a1(a1_2)
            end,
            v1
        )
    end)
    MessageBus.publishProtocolMethodRequest(
        self.PERMISSION_REQUEST_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
        {permissions = a2},
        (getPermissionRequestTelemetryData(a2))
    )

    return v1
end

function u82:getSupportedPermissionsList()
    -- Line: 394
    -- upvalues: u37 (val), createSequencedProtocolMethodCall (val), Promise (val), MessageBus (val)
    if u37 then
        return (createSequencedProtocolMethodCall(
            self.activeCalls,
            self.SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            self.SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
            {includeStatus = false},
            {},
            if not game:GetFastFlag("PermissionsProtocolNonStickyResponses") then nil else false
        ))
    end

    local v1 = Promise.new(function(a1, a2) -- Line: 403; upvalues: self (val)
        local SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = self.SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
        local subscriber = self.subscriber
        local v1 = if not game:GetFastFlag("PermissionsProtocolNonStickyResponses") then nil else false

        subscriber:subscribeProtocolMethodResponse(
            SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            function(a1_2)
                -- Line: 405
                -- upvalues: self (upval), SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR (val), a1 (val)
                self.subscriber:unsubscribeToProtocolMethodResponse(SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR)
                a1(a1_2)
            end,
            v1
        )
    end)
    MessageBus.publishProtocolMethodRequest(
        self.SUPPORTS_PERMISSIONS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
        {includeStatus = false},
        {}
    )

    return v1
end

function u82:supportsPermissions(a2) -- Line: 424; upvalues: u75 (val), Promise (val)
    assert((u75(a2)))
    return ((self:getSupportedPermissionsList()):andThen(function(a1) -- Line: 427; upvalues: a2 (val), Promise (upval)
        local v1
        local permissions = a1 and a1.permissions

        if not permissions then
            return Promise.reject()
        end

        for k, v in pairs(a2) do
            v1 = false

            for k2, i in pairs(permissions) do
                if v == i then
                    v1 = true
                    break
                end
            end

            if not v1 then
                return Promise.resolve(false)
            end
        end

        return Promise.resolve(true)
    end))
end

function u82.checkOrRequestPermissions(a1, a2) -- Line: 466; upvalues: u75 (val), Promise (val), u82 (val)
    assert((u75(a2)))
    return (a1:supportsPermissions(a2)):andThen(
        function(a1_2) -- Line: 469; upvalues: Promise (upval), u82 (upval), a1 (val), a2 (val)
            if not a1_2 then
                return Promise.resolve(u82.Status.UNSUPPORTED)
            end

            return ((a1:hasPermissions(a2)):andThen(function(a1_2)
                -- Line: 476
                -- upvalues: u82 (upval), Promise (upval), a1 (upval), a2 (upval)
                if a1_2.status == u82.Status.AUTHORIZED then
                    return Promise.resolve(a1_2.status)
                end

                return (a1:requestPermissions(a2)):andThen(function(a1) -- Line: 482; upvalues: Promise (upval)
                    return Promise.resolve(a1.status)
                end)
            end))
        end,
        function(a1) -- Line: 488; upvalues: Promise (upval), u82 (upval)
            return Promise.resolve(u82.Status.UNSUPPORTED)
        end
    )
end

function u82.shouldShowUpsell(a1, a2)
    -- Line: 503
    -- upvalues: GetFFlagLuaEnableShowUpsellMethod (val), Promise (val), u37 (val)
    -- upvalues: createSequencedProtocolMethodCall (val), getPermissionRequestTelemetryData (val), MessageBus (val)
    if not GetFFlagLuaEnableShowUpsellMethod() then
        return Promise.resolve({})
    end

    if u37 then
        return (createSequencedProtocolMethodCall(
            a1.activeCalls,
            a1.SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            a1.SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
            {permissions = a2},
            getPermissionRequestTelemetryData(a2),
            if not game:GetFastFlag("PermissionsProtocolNonStickyResponses") then nil else false
        ))
    end

    local v1 = Promise.new(function(a1_2, a2) -- Line: 516; upvalues: a1 (val)
        local SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = a1.SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
        local subscriber = a1.subscriber
        local v1 = if not game:GetFastFlag("PermissionsProtocolNonStickyResponses") then nil else false

        subscriber:subscribeProtocolMethodResponse(
            SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            function(a1_3)
                -- Line: 518
                -- upvalues: a1 (upval), SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR (val)
                -- upvalues: a1_2 (val)
                a1.subscriber:unsubscribeToProtocolMethodResponse(SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR)
                a1_2(a1_3)
            end,
            v1
        )
    end)
    MessageBus.publishProtocolMethodRequest(
        a1.SHOULD_SHOW_PERMISSION_UPSELL_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
        {permissions = a2},
        (getPermissionRequestTelemetryData(a2))
    )

    return v1
end

function u82.shouldShowRationale(a1, a2)
    -- Line: 539
    -- upvalues: u37 (val), createSequencedProtocolMethodCall (val), getPermissionRequestTelemetryData (val)
    -- upvalues: Promise (val), MessageBus (val)
    if u37 then
        return (createSequencedProtocolMethodCall(
            a1.activeCalls,
            a1.SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            a1.SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
            {permissions = a2},
            getPermissionRequestTelemetryData(a2),
            if not game:GetFastFlag("PermissionsProtocolNonStickyResponses") then nil else false
        ))
    end

    local v1 = Promise.new(function(a1_2, a2) -- Line: 548; upvalues: a1 (val)
        local SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = a1.SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
        local subscriber = a1.subscriber
        local v1 = if not game:GetFastFlag("PermissionsProtocolNonStickyResponses") then nil else false

        subscriber:subscribeProtocolMethodResponse(
            SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            function(a1_3)
                -- Line: 550
                -- upvalues: a1 (upval), SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR (val)
                -- upvalues: a1_2 (val)
                a1.subscriber:unsubscribeToProtocolMethodResponse(SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR)
                a1_2(a1_3)
            end,
            v1
        )
    end)
    MessageBus.publishProtocolMethodRequest(
        a1.SHOULD_SHOW_PERMISSION_RATIONALE_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
        {permissions = a2},
        (getPermissionRequestTelemetryData(a2))
    )

    return v1
end

function u82.isOpenNotificationSettingsSupported() -- Line: 569; upvalues: u82 (val), isVersionAtLeast (val)
    local v1
    local success, err = pcall(u82._getPlatform)

    if (if not success then nil else err) == Enum.Platform.IOS then
        return true
    end

    if v1 == Enum.Platform.Android then
        return game:GetFastFlag("EnableAndroidOpenNotificationSettings")
            and isVersionAtLeast(u82._getVersion(), game:GetFastString("AndroidOpenNotificationSettingsMinVersion"))
    end

    return false
end

function u82.openNotificationSettings(a1)
    -- Line: 587
    -- upvalues: u82 (val), Promise (val), u70 (val), callPushNotificationSettingsMethod (val)
    if not u82.isOpenNotificationSettingsSupported() then
        return Promise.resolve({status = u70.FAILED})
    end

    local success, err = pcall(u82._getPlatform)

    if (if not success then nil else err) == Enum.Platform.IOS then
        return (a1:requestPermissions({u82.Permissions.POST_NOTIFICATIONS})):andThen(
            function() -- Line: 593; upvalues: u70 (upval)
                return {status = u70.OPENED_APP_SETTINGS}
            end,
            function() -- Line: 595; upvalues: u70 (upval)
                return {status = u70.FAILED}
            end
        )
    end

    return ((callPushNotificationSettingsMethod(a1, a1.OPEN_NOTIFICATION_SETTINGS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, a1.OPEN_NOTIFICATION_SETTINGS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR)):timeout(u82._openNotificationSettingsTimeoutSeconds)):andThen(
        function(a1) -- Line: 603
            return {status = a1.status}
        end,
        function() -- Line: 605; upvalues: u70 (upval)
            return {status = u70.FAILED}
        end
    )
end

function u82.getPushNotificationsEnabled(a1)
    -- Line: 617
    -- upvalues: u82 (val), isVersionAtLeast (val), Promise (val), callPushNotificationSettingsMethod (val)
    local success, err = pcall(u82._getPlatform)

    if (if not success then nil else err) == Enum.Platform.Android then
        local FastFlag = game:GetFastFlag("EnableAndroidOpenNotificationSettings")
            and isVersionAtLeast(u82._getVersion(), game:GetFastString("AndroidOpenNotificationSettingsMinVersion"))

        if FastFlag then
            return ((callPushNotificationSettingsMethod(a1, a1.GET_PUSH_NOTIFICATIONS_ENABLED_PROTOCOL_METHOD_REQUEST_DESCRIPTOR, a1.GET_PUSH_NOTIFICATIONS_ENABLED_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR)):timeout(u82._getPushNotificationsEnabledTimeoutSeconds, "TIMEOUT")):andThen(function(a1)
                -- Line: 626
                return {enabled = a1.enabled}
            end)
        end
    end

    return Promise.reject("UNSUPPORTED")
end

u82.default = u82.new()

return u82