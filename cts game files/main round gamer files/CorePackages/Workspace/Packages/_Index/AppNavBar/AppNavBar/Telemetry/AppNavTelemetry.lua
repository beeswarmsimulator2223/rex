-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppNavBar.AppNavBar.Telemetry.AppNavTelemetry
-- Decompile time: 8.44 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local TelemetryService = require(Parent.MockableProxyServices).TelemetryService

require(Parent_2.Enum.Placement)

local DeviceTier = require(Parent.Devices).DeviceTier
local u21 = game:DefineFastFlag("AppNavDeviceTier", false)
local FFlagAppNavTelemetryLogger = require(Parent.SharedFlags).FFlagAppNavTelemetryLogger
local u35 = nil

if FFlagAppNavTelemetryLogger then
    u35 = require(Parent.Loggers).Logger:new("AppNavTelemetry")
end

local u36 = {
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}
local u43 = if not u21 then nil else DeviceTier.GetDeviceMemoryTier()
local u44 = {
    eventName = "AppNav_SwitchTab",
    throttlingPercentage = 10000,
    description = "App Nav switch tab",
    links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2026, 3, 12},
}
local u51 = {
    eventName = "AppNav_SwitchTab",
    throttlingPercentage = 10000,
    description = "App Nav switch tab",
    links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
    backends = {"EventIngest"},
    lastUpdated = {2026, 3, 12},
}
local u58 = {
    eventName = "AppNav_IsVisibleChanged",
    throttlingPercentage = 10000,
    description = "App Nav isVisible prop changed",
    links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {26, 3, 17},
}
local u65 = {
    eventName = "AppNav_IsVisibleChanged",
    throttlingPercentage = 10000,
    description = "App Nav isVisible prop changed",
    links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
    backends = {"EventIngest"},
    lastUpdated = {26, 3, 17},
}
local u72 = {
    eventName = "AppNav_PlacementChanged",
    throttlingPercentage = 10000,
    description = "App Nav placement prop changed",
    links = "https://roblox.atlassian.net/wiki/x/1ACaAQE",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 3, 17},
}
local u79 = nil

local function reportSwitchTab(a1, a2, a3)
    -- Line: 89
    -- upvalues: TelemetryService (val), u44 (val), u21 (val), u43 (val), u51 (val), u36 (val)
    -- upvalues: FFlagAppNavTelemetryLogger (val), u35 (ref)
    -- types: a1: string, a2: string, a3: number
    TelemetryService:LogStat(
        u44,
        {
            customFields = {
                previous_page = a1,
                current_page = a2,
                device_tier = if not u21 then nil else u43,
            },
        },
        a3
    )

    TelemetryService:LogEvent(
        u51,
        {
            customFields = {previous_page = a1, current_page = a2, duration = a3},
            standardizedFields = u36,
        }
    )

    if FFlagAppNavTelemetryLogger then
        u35:info("AppNav switch_tab previous={} current={} duration_ms={} device_tier={}", tostring(a1), tostring(a2), string.format("%.2f", a3), (tostring(u43)))
    end
end

local u92 = nil

local function reportVisibility(a1, a2)
    -- Line: 142
    -- upvalues: TelemetryService (val), u58 (val), u21 (val), u43 (val), u65 (val), u36 (val)
    -- upvalues: FFlagAppNavTelemetryLogger (val), u35 (ref)
    -- types: a1: boolean, a2: number
    TelemetryService:LogStat(
        u58,
        {customFields = {is_visible = a1, device_tier = if not u21 then nil else u43}},
        a2
    )

    TelemetryService:LogEvent(
        u65,
        {customFields = {is_visible = a1, duration = a2}, standardizedFields = u36}
    )

    if FFlagAppNavTelemetryLogger then
        u35:info("AppNav is_visible_changed is_visible={} duration_ms={} device_tier={}", tostring(a1), string.format("%.2f", a2), (tostring(u43)))
    end
end

local u96 = nil

return {
    logSwitchTabStart = function(a1, a2) -- Line: 81; upvalues: u79 (ref); types: a1: string, a2: string
        u79 = {previousPage = a1, nextPage = a2, startTime = os.clock()}
    end,
    logSwitchTabEnd = function(a1) -- Line: 116; upvalues: u79 (ref), reportSwitchTab (val); types: a1: string
        if not u79 then
            return
        end

        if a1 ~= u79.nextPage then
            u79 = nil
            return
        end

        local previousPage = u79.previousPage
        local v1 = (os.clock() - u79.startTime) * 1000
        u79 = nil

        reportSwitchTab(previousPage, a1, v1)
    end,
    logVisibilityStart = function(a1) -- Line: 135; upvalues: u92 (ref); types: a1: boolean
        u92 = {nextValue = a1, startTime = os.clock()}
    end,
    logVisibilityEnd = function(a1) -- Line: 166; upvalues: u92 (ref), reportVisibility (val); types: a1: boolean
        if not u92 then
            return
        end

        if a1 ~= u92.nextValue then
            u92 = nil
            return
        end

        local v1 = (os.clock() - u92.startTime) * 1000
        u92 = nil

        reportVisibility(a1, v1)
    end,
    logPlacement = function(a1)
        -- Line: 184
        -- upvalues: u96 (ref), TelemetryService (val), u72 (val), FFlagAppNavTelemetryLogger (val), u35 (ref)
        if a1 == u96 then
            return
        end

        TelemetryService:LogCounter(
            u72,
            {customFields = {previous_placement = u96, current_placement = a1}}
        )

        if FFlagAppNavTelemetryLogger then
            u35:info("AppNav placement_changed previous={} current={}", tostring(u96), (tostring(a1)))
        end

        u96 = a1
    end,
    reset = function() -- Line: 202; upvalues: u79 (ref), u92 (ref), u96 (ref)
        u79 = nil
        u92 = nil
        u96 = nil
    end,
}