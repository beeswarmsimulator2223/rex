-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.AppChatPerfTracker
-- Decompile time: 7.25 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.TimeToInteractiveTracker)

local AppChatPerfEventInfo = require(AppChat.Telemetry.AppChatPerfEventInfo)
local AppChatTTITracker = require(AppChat.Telemetry.AppChatTTITracker)
local AppChatIntervalTracker = require(AppChat.Telemetry.AppChatIntervalTracker)

return {
    Events = AppChatPerfEventInfo.Events,
    Milestone = AppChatTTITracker.Milestone,
    Hooks = AppChatTTITracker.Hooks,
    setSharedContext = function(a1) -- Line: 33; upvalues: AppChatTTITracker (val); types: a1: table
        AppChatTTITracker.setSharedContext(a1)
    end,
    isActive = function(a1, a2)
        -- Line: 37
        -- upvalues: AppChatPerfEventInfo (val), AppChatTTITracker (val), AppChatIntervalTracker (val)
        local v1 = a2 or {}

        if AppChatPerfEventInfo.isTTIEvent(a1) then
            return AppChatTTITracker.isActive(a1, v1)
        end

        return AppChatIntervalTracker.isActive(a1)
    end,
    start = function(a1, a2, a3)
        -- Line: 47
        -- upvalues: AppChatPerfEventInfo (val), AppChatTTITracker (val), AppChatIntervalTracker (val)
        -- types: a3: userdata?
        local v1 = a2 or {}

        if AppChatPerfEventInfo.isTTIEvent(a1) then
            return AppChatTTITracker.start(a1, v1)
        end

        return AppChatIntervalTracker.start(a1, v1, a3)
    end,
    finish = function(a1, a2)
        -- Line: 55
        -- upvalues: AppChatPerfEventInfo (val), AppChatTTITracker (val), AppChatIntervalTracker (val)
        local v1 = a2 or {}

        if AppChatPerfEventInfo.isTTIEvent(a1) then
            return AppChatTTITracker.finish(a1, v1)
        end

        return AppChatIntervalTracker.finish(a1)
    end,
    getEventName = function(a1) -- Line: 63; upvalues: AppChatPerfEventInfo (val), AppChatTTITracker (val)
        if AppChatPerfEventInfo.isTTIEvent(a1) then
            return AppChatTTITracker.getEventName(a1)
        end

        return nil
    end,
    trackMilestone = function(a1, a2, a3) -- Line: 70; upvalues: AppChatPerfEventInfo (val), AppChatTTITracker (val)
        local v1 = a3 or {}

        if AppChatPerfEventInfo.isTTIEvent(a1) then
            return AppChatTTITracker.trackMilestone(a1, a2, v1)
        end

        return false
    end,
    trackSubphase = function(a1, a2, a3, a4) -- Line: 78; upvalues: AppChatPerfEventInfo (val), AppChatTTITracker (val)
        local v1 = a4 or {}

        if AppChatPerfEventInfo.isTTIEvent(a1) then
            return AppChatTTITracker.trackSubphase(a1, a2, a3, v1)
        end

        return false
    end,
    trackRequest = function(a1, a2, a3, a4)
        -- Line: 91
        -- upvalues: AppChatPerfEventInfo (val), AppChatTTITracker (val)
        -- types: a3: string
        local v1 = a4 or {}

        if AppChatPerfEventInfo.isTTIEvent(a1) then
            return AppChatTTITracker.trackRequest(a1, a2, a3, v1)
        end

        return false
    end,
    cancel = function(a1, a2)
        -- Line: 104
        -- upvalues: AppChatPerfEventInfo (val), AppChatTTITracker (val), AppChatIntervalTracker (val)
        local v1 = a2 or {}

        if AppChatPerfEventInfo.isTTIEvent(a1) then
            return AppChatTTITracker.cancel(a1, v1)
        end

        return AppChatIntervalTracker.cancel(a1)
    end,
}