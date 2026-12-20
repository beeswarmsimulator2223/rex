-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Telemetry.logFriendsCallingTelemetry
-- Decompile time: 7.73 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local HttpService = game:GetService("HttpService")
local TelemetryService = game:GetService("TelemetryService")
local AppStorageService = game:GetService("AppStorageService")
local FFlagFriendsCallingDebugTraceLua = require(FriendsCalling.Flags.FFlagFriendsCallingDebugTraceLua)

require(FriendsCalling.Enums.FriendsCallingTelemetryEvent)
require(FriendsCalling.Enums.FriendsCallingTelemetryEventType)
require(FriendsCalling.Enums.FriendsCallingTelemetrySurface)

local getLocalUserId = require(FriendsCalling.Utils.getLocalUserId)
local u40 = {
    eventName = "FriendsCallingDebugTrace",
    description = "Per-callId debug trace of LuaApp friends-calling actions, state, and failures.",
    backends = {"Points"},
}
u40.throttlingPercentage = game:DefineFastInt("FriendsCallingDebugTraceLuaThrottleHundredthsPercent", 0)
u40.lastUpdated = {2026, 12, 1}

local function encodeDetail(a1) -- Line: 33; upvalues: HttpService (val); types: a1: table?
    if a1 ~= nil and next(a1) ~= nil then
        local success, err = pcall(HttpService.JSONEncode, HttpService, a1)

        if success then
            return err
        end

        return "{\"encodeError\":true}"
    end

    return "{}"
end

local function getUserId() -- Line: 42; upvalues: getLocalUserId (val)
    local success, err = pcall(getLocalUserId)

    if success and err ~= nil then
        return (tostring(err))
    end

    return nil
end

local function getDeviceId() -- Line: 47; upvalues: AppStorageService (val)
    local success, err = pcall(function() -- Line: 48; upvalues: AppStorageService (upval)
        return AppStorageService:GetItem("BrowserTrackerId")
    end)

    if success and typeof(err) == "string" and err ~= "" and err ~= "-1" then
        return err
    end

    return nil
end

local function sendDebugTrace(a1, a2, a3, a4, a5)
    -- Line: 57
    -- upvalues: HttpService (val), getLocalUserId (val), AppStorageService (val), TelemetryService (val), u40 (val)
    -- types: a4: string?, a5: table?
    pcall(function()
        -- Line: 60
        -- upvalues: a1 (val), a4 (val), a2 (val), a3 (val), a5 (val), HttpService (upval), getLocalUserId (upval)
        -- upvalues: AppStorageService (upval), TelemetryService (upval), u40 (upval)
        local v1
        local v2 = {
            source = "LuaApp",
            surface = a1,
            callId = a4 or "",
            event = a2,
            event_type = a3,
        }

        if a5 == nil then
            v1 = "{}"
        elseif next(a5) ~= nil then
            local v3 = HttpService
            local success, err = pcall(HttpService.JSONEncode, v3, a5)
            v1 = if not success then "{\"encodeError\":true}" else err
        else
            v1 = "{}"
        end

        v2.detail = v1
        local success_2, err_2 = pcall(getLocalUserId)
        v1 = if not success_2 then nil else if err_2 == nil then nil else tostring(err_2)

        if v1 ~= nil then
            v2.userId = v1
        end

        local success_3, err_3 = pcall(function() -- Line: 48; upvalues: AppStorageService (upval)
            return AppStorageService:GetItem("BrowserTrackerId")
        end)
        local v4 = if not success_3 then
            nil
        else
            if typeof(err_3) ~= "string" then
                nil
            else
                if err_3 == "" then nil else if err_3 == "-1" then nil else err_3

        if v4 ~= nil then
            v2.deviceId = v4
        end

        TelemetryService:LogEvent(
            u40,
            {
                customFields = v2,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddOsInfo,
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                },
            }
        )
    end)
end

return function(a1, a2, a3, a4, a5)
    -- Line: 87
    -- upvalues: FFlagFriendsCallingDebugTraceLua (val), HttpService (val), getLocalUserId (val)
    -- upvalues: AppStorageService (val), TelemetryService (val), u40 (val)
    -- types: a4: string?, a5: table?
    if FFlagFriendsCallingDebugTraceLua then
        pcall(function()
            -- Line: 60
            -- upvalues: a1 (val), a4 (val), a2 (val), a3 (val), a5 (val), HttpService (upval), getLocalUserId (upval)
            -- upvalues: AppStorageService (upval), TelemetryService (upval), u40 (upval)
            local v1
            local v2 = {
                source = "LuaApp",
                surface = a1,
                callId = a4 or "",
                event = a2,
                event_type = a3,
            }

            if a5 == nil then
                v1 = "{}"
            elseif next(a5) ~= nil then
                local v3 = HttpService
                local success, err = pcall(HttpService.JSONEncode, v3, a5)
                v1 = if not success then "{\"encodeError\":true}" else err
            else
                v1 = "{}"
            end

            v2.detail = v1
            local success_2, err_2 = pcall(getLocalUserId)
            v1 = if not success_2 then nil else if err_2 == nil then nil else tostring(err_2)

            if v1 ~= nil then
                v2.userId = v1
            end

            local success_3, err_3 = pcall(function() -- Line: 48; upvalues: AppStorageService (upval)
                return AppStorageService:GetItem("BrowserTrackerId")
            end)
            local v4 = if not success_3 then
                nil
            else
                if typeof(err_3) ~= "string" then
                    nil
                else
                    if err_3 == "" then nil else if err_3 == "-1" then nil else err_3

            if v4 ~= nil then
                v2.deviceId = v4
            end

            TelemetryService:LogEvent(
                u40,
                {
                    customFields = v2,
                    standardizedFields = {
                        Enum.TelemetryStandardizedField.AddOsInfo,
                        Enum.TelemetryStandardizedField.AddSessionInfo,
                    },
                }
            )
        end)
    end
end