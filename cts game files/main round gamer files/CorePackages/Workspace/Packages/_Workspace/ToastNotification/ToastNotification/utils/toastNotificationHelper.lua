-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.utils.toastNotificationHelper
-- Decompile time: 11.33 ms

local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local type = require(Parent.type)
local constants = require(Parent.constants)
local dependencies = require(Parent.dependencies)
local Logger = require(Parent.Logger)
local Cryo = dependencies.Cryo
local TimeTrigger = dependencies.ToastNotificationProtocolEnums.TimeTrigger
local FFlagFriendshipNotifsUseSendrExperiment = require(Parent_2.SharedFlags).FFlagFriendshipNotifsUseSendrExperiment

local function v1(a1, a2) -- Line: 43
    if not a1 then
        return {a2}
    end

    table.insert(a1, a2)

    return a1
end

local function v2(a1) -- Line: 55
    if a1.button ~= nil then
        return "button"
    end

    if a1.textBody ~= nil then
        return "textBody"
    end

    if a1.thumbnail ~= nil then
        return "thumbnail"
    end

    if a1.metaAction ~= nil then
        return "metaAction"
    end

    if a1.singleMetaAction ~= nil then
        return "singleMetaAction"
    end

    return "unknown"
end

local function u37(a1) -- Line: 70
    local v1, v2, v3, v4

    if not a1 then
        return nil
    end

    local v5 = {}
    local v6 = a1

    for i, v in ipairs(a1.visualItems) do
        v2 = if v.button == nil then
            if v.textBody == nil then
                if v.thumbnail == nil then
                    if v.metaAction == nil then
                        if v.singleMetaAction == nil then "unknown" else "singleMetaAction"
                    else
                        "metaAction"
                else
                    "thumbnail"
            else
                "textBody"
        else
            "button"

        if v2 ~= "unknown" then
            v4 = v5[v2]
            v1 = v[v2]

            if not v4 then
                v3 = {v1}
            else
                table.insert(v4, v1)

                v3 = v4
            end

            v5[v2] = v3
        end
    end

    return {
        layoutKey = v6.layoutKey,
        name = v6.name,
        timeOnScreenMs = v6.timeOnScreenMs,
        visualItems = v5,
    }
end

local u40 = {
    positionX = 1,
    positionXOffset = -5,
    positionY = 0,
    anchorX = 1,
    anchorY = 0,
}
local u41 = {
    positionX = 1,
    positionXOffset = 20,
    positionY = 0,
    anchorX = 0,
    anchorY = 0,
}
local u42 = {
    positionX = 0.5,
    positionXOffset = 0,
    positionY = 0,
    anchorX = 0.5,
    anchorY = 0,
}
local u43 = {
    positionX = 0.5,
    positionXOffset = 0,
    positionY = 0,
    anchorX = 0.5,
    anchorY = 1,
}
local u47 = Vector2.new(800, 600)

local function v3(a1) -- Line: 159; upvalues: constants (val); types: a1: userdata
    local NotificationRightInset = constants.FRRToastPosition.NotificationRightInset
    return a1.Y
        * (constants.FRRToastPosition.NotificationFrameTopScale
            + constants.FRRToastPosition.NotificationFrameHeightScale)
        - NotificationRightInset
end

local function u50(a1, a2, a3)
    -- Line: 176
    -- upvalues: constants (val)
    -- types: a1: boolean, a2: boolean?, a3: userdata
    local NotificationRightInset = constants.FRRToastPosition.NotificationRightInset
    local v1 = a3.Y
        * (constants.FRRToastPosition.NotificationFrameTopScale
            + constants.FRRToastPosition.NotificationFrameHeightScale)
        - NotificationRightInset
        - a3.Y
    local v2 = {
        positionX = 1,
        positionY = 1,
        anchorX = 1,
        anchorY = 1,
        positionXOffset = -constants.FRRToastPosition.NotificationRightInset,
        positionYOffset = v1,
    }

    if a1 or a2 then
        return v2
    end

    return {
        positionX = 1,
        positionXOffset = 20,
        positionY = 1,
        anchorX = 0,
        anchorY = 1,
        positionYOffset = v1,
    }
end

return {
    calculateToastPosition = function(a1, a2, a3, a4, a5, a6)
        -- Line: 210
        -- upvalues: FFlagFriendshipNotifsUseSendrExperiment (val), u47 (val), u50 (val), GuiService (val), Cryo (val)
        -- upvalues: u40 (val), u42 (val), u41 (val), u43 (val)
        -- types: a1: boolean, a2: boolean, a3: number, a4: boolean?, a5: string?, a6: userdata?
        if FFlagFriendshipNotifsUseSendrExperiment and a5 == "legacyBottomRight" then
            return (u50(a1, a4, a6 or workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or u47))
        end

        local GuiInset = if not GuiService then Vector2.new(0, 0) else GuiService:GetGuiInset()
        local v1 = if not GuiService then 60 else GuiInset.Y + 20

        if a1 then
            if a2 then
                return Cryo.Dictionary.union(
                    u40,
                    {positionYOffset = a3}
                )
            end

            return Cryo.Dictionary.union(
                u42,
                {positionYOffset = a3 + GuiInset.Y}
            )
        end

        if a2 then
            if a4 then
                return Cryo.Dictionary.union(
                    u40,
                    {positionYOffset = a3}
                )
            end

            return Cryo.Dictionary.union(
                u41,
                {positionYOffset = a3}
            )
        end

        if a4 then
            return Cryo.Dictionary.union(
                u42,
                {positionYOffset = a3 + GuiInset.Y}
            )
        end

        return Cryo.Dictionary.union(
            u43,
            {positionYOffset = -1 * v1}
        )
    end,
    getNotificationScript2LegacyToastOffsets = if not FFlagFriendshipNotifsUseSendrExperiment then
        nil
    else
        function(a1) -- Line: 169; upvalues: constants (val); types: a1: userdata
            local NotificationRightInset = constants.FRRToastPosition.NotificationRightInset
            local v1 = a1.Y
                * (constants.FRRToastPosition.NotificationFrameTopScale
                    + constants.FRRToastPosition.NotificationFrameHeightScale)
                - NotificationRightInset
                - a1.Y

            return -constants.FRRToastPosition.NotificationRightInset, v1
        end,
    calculateTimeRemaining = function(a1, a2, a3) -- Line: 307; upvalues: TimeTrigger (val); types: a2: number?, a3: number?
        local v1 = a2 or DateTime.now().UnixTimestampMillis
        local v2 = a3 or DateTime.now().UnixTimestampMillis
        local v3 = 0

        if a1.trigger == TimeTrigger.OnReceive then
            v3 = a1.timespanMs - (DateTime.now().UnixTimestampMillis - v1)
        elseif a1.trigger == TimeTrigger.OnDisplay then
            v3 = a1.timespanMs - (DateTime.now().UnixTimestampMillis - v2)
        end

        return (math.max(v3, 0))
    end,
    getDeviceOrientation = function(a1) -- Line: 23; upvalues: type (val); types: a1: userdata
        if a1.Y < a1.X then
            return type.DeviceOrientationEnum.Landscape
        end

        return type.DeviceOrientationEnum.Portrait
    end,
    getNotificationSize = function(a1, a2) -- Line: 29; upvalues: constants (val); types: a1: boolean, a2: number
        if a2 < constants.FullWidthDeviceThreshold then
            return UDim2.new(0, a2 - 24, 0, 0)
        end

        if not a1 then
            return UDim2.new(0, constants.InAppToastWidth, 0, 0)
        end

        if a2 < constants.CompactCardThreashold then
            return UDim2.new(0, constants.InExperienceToastWidth, 0, 0)
        end

        return UDim2.new(0, constants.InAppToastWidth, 0, 0)
    end,
    marshalNotificationData = function(a1) -- Line: 97; upvalues: u37 (val)
        local v1 = {
            currentState = a1.content.currentState,
            notificationType = a1.content.notificationType,
            id = a1.content.id,
            priority = a1.content.priority,
            clientEventsPayload = a1.content.clientEventsPayload,
            deliverTimestamp = a1.deliverTimestamp,
            notificationReceivedTimestampMs = a1.notificationReceivedTimestampMs,
            timers = a1.content.timers,
            luaNotifInfo = a1.luaNotifInfo,
        }

        if a1.content.states then
            v1.state = u37(a1.content.states[a1.content.currentState])
        end

        return v1
    end,
    isToastToRight = function(a1) -- Line: 120; upvalues: type (val)
        if a1 == type.DeviceOrientationEnum.Landscape then
            return true
        end

        return false
    end,
    isDesktopDevice = function() -- Line: 261; upvalues: UserInputService (val)
        local None = Enum.Platform.None
        pcall(function() -- Line: 263; upvalues: None (ref), UserInputService (upval)
            None = UserInputService:GetPlatform()
        end)

        local v1 = true

        if None ~= Enum.Platform.Windows then
            v1 = true

            if None ~= Enum.Platform.OSX then
                v1 = None == Enum.Platform.UWP
            end
        end

        return v1
    end,
    getNearestWholeNumber = function(a1) -- Line: 274; types: a1: number
        if a1 % 1 < 0.5 then
            return (math.floor(a1))
        end

        return (math.ceil(a1))
    end,
    getTimerFromCardData = function(a1, a2) -- Line: 289; upvalues: Logger (val), TimeTrigger (val); types: a2: string
        if a1 and a1.timers and a1.timers[a2] then
            return a1.timers[a2]
        end

        Logger:warning("timerKey {} not found in list of timers. Using default.", a2)

        return {timespanMs = 0, trigger = TimeTrigger.OnDisplay}
    end,
    fireEvent = function(a1, a2) -- Line: 255; types: a2: table?
        a1.sendEventDeferred("ToastNotification", "toastNotificationClientEvent", a2)
    end,
    isUserThumbnail = function(a1) -- Line: 326; upvalues: type (val)
        local v1 = true

        if a1.idType ~= type.SENDERThumbnailTypeEnum.User then
            v1 = a1.idType == type.SENDERThumbnailTypeEnum.AvatarImageUrl
        end

        return v1
    end,
}