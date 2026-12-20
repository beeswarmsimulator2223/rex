-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.ToastNotificationSnoozeManager
-- Decompile time: 22.40 ms

local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local Parent = script.Parent
local analyticsService = require(Parent.analytics.analyticsService)
local dependencies = require(Parent.dependencies)
local NotificationSnoozedSignal = require(Parent.Signals).NotificationSnoozedSignal
local type_2 = require(Parent.type)
local Cryo = dependencies.Cryo
local LocalStorage = dependencies.LocalStorage
local NotificationModalsManager = dependencies.NotificationModalsManager
local UIBlox = dependencies.UIBlox
local FFlagKeepSideSheetOpenBesideMenu = dependencies.SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local Images = UIBlox.App.ImageSet.Images
local LocalStorageKey = LocalStorage.Enums.LocalStorageKey
local u37 = {}
u37.__index = u37

function u37:_batchNotificationAction(a2, a3)
    -- Line: 32
    -- upvalues: type_2 (val), NotificationSnoozedSignal (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- types: self: table, a2: table, a3: string
    local notificationType_2, snoozedNotificationTypes, v1

    for i, v in ipairs(
        if type(a2.notificationType) ~= "table" then
            {a2.notificationType}
        else
            a2.notificationType
    ) do
        if a3 == type_2.SnoozeActionEnum.Mute then
            snoozedNotificationTypes = self.snoozedNotificationTypes
            v1 = {
                durationMinutes = a2.durationMinutes,
                snoozedTimestampMs = DateTime.now().UnixTimestampMillis,
            }
            snoozedNotificationTypes[v] = v1
        elseif a3 == type_2.SnoozeActionEnum.Unmute and self.snoozedNotificationTypes[v] then
            self.snoozedNotificationTypes[v] = nil
        end
    end

    self:_updateAppStorage()

    local v2 = a2.context or ""

    for i2, i3 in ipairs(notificationType_2) do
        self._eventStream.sendEventDeferred(
            v2,
            "notificationSnoozedEvent",
            {action_type = a3, duration_minutes = a2.durationMinutes, notification_type = i3}
        )

        NotificationSnoozedSignal:fire({
            actionType = a3,
            context = a2.context,
            durationMinutes = a2.durationMinutes,
            notificationType = i3,
        })
    end

    if a2.modalMessage and a2.modalMessage ~= "" then
        self:_showNotificationsModal(a2.modalMessage, if not FFlagKeepSideSheetOpenBesideMenu then nil else a2.displayOrder)
    end
end

function u37._isExpiredSnooze(a1) -- Line: 95; types: a1: table
    if a1.durationMinutes ~= -1 then
        local v1 = (DateTime.now().UnixTimestampMillis - a1.snoozedTimestampMs) / 1000

        if a1.durationMinutes * 60 <= v1 then
            return true
        end
    end

    return false
end

function u37._showNotificationsModal(a1, a2, a3)
    -- Line: 109
    -- upvalues: NotificationModalsManager (val), Images (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- types: a1: table, a2: string, a3: number?
    NotificationModalsManager.SetUIBloxToast(
        {iconImage = Images["icons/common/notificationOn"], toastTitle = a2},
        if not FFlagKeepSideSheetOpenBesideMenu then nil else a3
    )
end

function u37:_updateAppStorage() -- Line: 126; upvalues: LocalStorageKey (val), HttpService (val)
    self._appStorageService:SetItem(LocalStorageKey.SnoozedNotificationTypesLocalStorageKey, (HttpService:JSONEncode(self.snoozedNotificationTypes)))
    self._appStorageService:Flush()
end

function u37.unmuteNotification(a1, a2) -- Line: 143; upvalues: type_2 (val); types: a1: table, a2: table
    a1:_batchNotificationAction(a2, type_2.SnoozeActionEnum.Unmute)
end

function u37.snoozeNotification(a1, a2) -- Line: 162; upvalues: type_2 (val); types: a1: table, a2: table
    a1:_batchNotificationAction(a2, type_2.SnoozeActionEnum.Mute)
end

function u37.isSnoozedNotificationType(a1, a2) -- Line: 180; upvalues: Cryo (val); types: a1: table, a2: string
    if not a1.snoozedNotificationTypes[a2] then
        return false
    end

    if not a1._isExpiredSnooze(a1.snoozedNotificationTypes[a2]) then
        return true
    end

    a1.snoozedNotificationTypes = Cryo.Dictionary.omit(a1.snoozedNotificationTypes, a2)
    a1:_updateAppStorage()

    return false
end

function u37.new(a1)
    -- Line: 198
    -- upvalues: analyticsService (val), u37 (val), LocalStorageKey (val), HttpService (val)
    local u1 = {_appStorageService = a1, _eventStream = analyticsService.EventStream}
    u1.snoozedNotificationTypes = {}

    setmetatable(u1, u37)

    local v1 = {}
    local v2 = {}
    local v3 = false
    local success, err = pcall(function() -- Line: 211; upvalues: u1 (val), LocalStorageKey (upval)
        return u1._appStorageService:GetItem(LocalStorageKey.SnoozedNotificationTypesLocalStorageKey)
    end)

    if success and err ~= "" then
        local success_2, err_2 = pcall(function() -- Line: 216; upvalues: HttpService (upval), err (val)
            return HttpService:JSONDecode(err)
        end)

        if success_2 then
            v1 = err_2
        end
    end

    for k, v in pairs(v1) do
        if not u1._isExpiredSnooze(v) then
            v2[k] = v
        else
            v3 = true
        end
    end

    u1.snoozedNotificationTypes = v2

    if v3 then
        u1:_updateAppStorage()
    end

    return u1
end

u37.default = u37.new(AppStorageService)

return u37