-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.RobloxTelemetry.TimeToLoginTracker
-- Decompile time: 14.00 ms

local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local Parent = (script:FindFirstAncestor("AuthAnalytics")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local TelemetryConfigs = require(script.Parent.TelemetryConfigs)

local function getWallClockMillis() -- Line: 52
    return DateTime.now().UnixTimestampMillis
end

local function createTimeToLoginTracker(a1, a2, a3, a4)
    -- Line: 56
    -- upvalues: getWallClockMillis (val), MemStorageService (val), HttpService (val), TelemetryConfigs (val)
    -- types: a1: table, a2: function?, a3: table?, a4: table?
    local u5 = a2

    if not u5 then
        u5 = getWallClockMillis
    end

    local u8 = a3

    if not u8 then
        u8 = MemStorageService
    end

    local u12 = a4

    if not u12 then
        u12 = HttpService
    end

    local function readPendingAttempt() -- Line: 66; upvalues: u8 (val), u12 (val)
        local Item = u8:GetItem("TimeToLoginPending")

        if Item ~= nil and Item ~= "" then
            local success, err = pcall(function() -- Line: 72; upvalues: u12 (upval), Item (val)
                return u12:JSONDecode(Item)
            end)

            if success and type(err) == "table" then
                local loginType = err.loginType
                local identifierType = err.identifierType
                local startTimeMillis = err.startTimeMillis

                if type(loginType) == "string"
                    and type(identifierType) == "string"
                    and type(startTimeMillis) == "number" then
                    return {
                        loginType = loginType,
                        identifierType = identifierType,
                        startTimeMillis = startTimeMillis,
                        twoStepVerification = err.twoStepVerification == true,
                    }
                end

                return nil
            end

            return nil
        end

        return nil
    end

    local function writePendingAttempt(a1) -- Line: 94; upvalues: u8 (val), u12 (val); types: a1: table
        u8:SetItem(
            "TimeToLoginPending",
            (u12:JSONEncode({
                loginType = a1.loginType,
                identifierType = a1.identifierType,
                startTimeMillis = a1.startTimeMillis,
                twoStepVerification = a1.twoStepVerification,
            }))
        )
    end

    local function pendingAgeMillis(a1) -- Line: 113; upvalues: u5 (val); types: a1: table
        return u5() - a1.startTimeMillis
    end

    local function reportInvalidDuration(a1_2, a2)
        -- Line: 117
        -- upvalues: a1 (val), TelemetryConfigs (upval)
        -- types: a1_2: table, a2: string
        a1:logRobloxTelemetryCounter(
            TelemetryConfigs.TimeToLoginInvalidDurationConfig,
            1,
            {loginType = a1_2.loginType, reason = a2}
        )
    end

    return {
        start = function(a1, a2) -- Line: 152; upvalues: u5 (val), u8 (val), u12 (val); types: a1: string, a2: string?
            if a1 ~= nil and a1 ~= "" then
                local v1 = {
                    twoStepVerification = false,
                    loginType = a1,
                    identifierType = a2 or "Unknown",
                    startTimeMillis = u5(),
                }
                u8:SetItem(
                    "TimeToLoginPending",
                    (u12:JSONEncode({
                        loginType = v1.loginType,
                        identifierType = v1.identifierType,
                        startTimeMillis = v1.startTimeMillis,
                        twoStepVerification = v1.twoStepVerification,
                    }))
                )
            end
        end,
        markTwoStepVerification = function() -- Line: 167; upvalues: readPendingAttempt (val), u8 (val), u12 (val)
            local v1 = readPendingAttempt()

            if v1 ~= nil and not v1.twoStepVerification then
                v1.twoStepVerification = true
                u8:SetItem(
                    "TimeToLoginPending",
                    (u12:JSONEncode({
                        loginType = v1.loginType,
                        identifierType = v1.identifierType,
                        startTimeMillis = v1.startTimeMillis,
                        twoStepVerification = v1.twoStepVerification,
                    }))
                )
            end
        end,
        cancel = function() -- Line: 106; upvalues: u8 (val)
            u8:SetItem("TimeToLoginPending", "")
        end,
        finish = function()
            -- Line: 124
            -- upvalues: readPendingAttempt (val), u8 (val), u5 (val), a1 (val), TelemetryConfigs (upval)
            local v1 = readPendingAttempt()

            if v1 == nil then
                return
            end

            u8:SetItem("TimeToLoginPending", "")

            local v2 = u5() - v1.startTimeMillis

            if v2 < 0 then
                a1:logRobloxTelemetryCounter(
                    TelemetryConfigs.TimeToLoginInvalidDurationConfig,
                    1,
                    {reason = "negative", loginType = v1.loginType}
                )
                return
            end

            if v2 > 600000 then
                a1:logRobloxTelemetryCounter(
                    TelemetryConfigs.TimeToLoginInvalidDurationConfig,
                    1,
                    {reason = "stale", loginType = v1.loginType}
                )
                return
            end

            a1:logRobloxTelemetryStat(
                TelemetryConfigs.TimeToLoginStatConfig,
                math.floor(v2),
                {
                    loginType = v1.loginType,
                    identifierType = v1.identifierType,
                    twoStepVerification = tostring(v1.twoStepVerification),
                }
            )
        end,
    }
end

return {
    create = createTimeToLoginTracker,
    default = createTimeToLoginTracker(LoggingProtocol.default),
}