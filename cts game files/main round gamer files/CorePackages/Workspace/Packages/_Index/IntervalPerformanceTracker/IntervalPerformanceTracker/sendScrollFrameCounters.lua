-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IntervalPerformanceTracker.IntervalPerformanceTracker.sendScrollFrameCounters
-- Decompile time: 18.50 ms

local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("IntervalPerformanceTracker").Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local default = LoggingProtocol.default
local isSpatial = require(Parent.AppCommonLib).isSpatial
local DeviceTier = require(Parent.Devices).DeviceTier
local FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels = require(Parent.SharedFlags).FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels
local JANKY_FRAME_BANDS = require(script.Parent.ScrollFrameBands).JANKY_FRAME_BANDS
local u38 = {eventName = "luaScrollFrameBucket", links = ""}
u38.backends = {LoggingProtocol.TelemetryBackends.Counter}
u38.lastUpdated = {2026, 9, 1}
u38.description = if not FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels then
    "Per-frame-time-band frame counts for scroll perf; one increment per band per scroll session."
else
    "Per-frame-time-band frame counts for scroll perf; one increment per band per scroll session. Carries length_band and velocity_band labels when available."
local u50 = {eventName = "luaScrollSession", links = ""}
u50.backends = {LoggingProtocol.TelemetryBackends.Counter}
u50.lastUpdated = {2026, 9, 1}
u50.description = if not FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels then
    "Completed scroll-session count for scroll perf; one increment per session. Carries a jank_band label (per-session % of frames >= 18 ms, bucketed) so sum by jank_band is the session count and the per-band split reproduces the rollup's sessions_jank_* histogram."
else
    "Completed scroll-session count for scroll perf; one increment per session. Carries a jank_band label (per-session % of frames >= 18 ms, bucketed) so sum by jank_band is the session count and the per-band split reproduces the rollup's sessions_jank_* histogram. Also carries length_band (seconds) and velocity_band (screens per second) when available."

local function bandFor(a1, a2, a3) -- Line: 54; types: a1: number, a2: table, a3: table
    for i, j in a2 do
        if a1 < j then
            return a3[i]
        end
    end

    return a3[#a3]
end

local u65 = {2, 4, 6, 8, 10, 15, 20, 25, 30, 40, 50, 60, 80}
local u79 = {
    "0_2",
    "2_4",
    "4_6",
    "6_8",
    "8_10",
    "10_15",
    "15_20",
    "20_25",
    "25_30",
    "30_40",
    "40_50",
    "50_60",
    "60_80",
    "80_100",
}

local function jankBandForRate(a1) -- Line: 83; upvalues: u65 (val), u79 (val); types: a1: number
    for i, j in u65 do
        if a1 < j then
            return u79[i]
        end
    end

    return u79[#u79]
end

local u95 = {1.5, 3}
local u98 = {"0_to_1_5s", "1_5s_to_3s", "3s_plus"}
local u102 = {0.75, 1.5}
local u105 = {"0_to_0_75", "0_75_to_1_5", "1_5_plus"}
local u109 = nil

local function getMemTier() -- Line: 109; upvalues: u109 (ref), DeviceTier (val)
    if u109 == nil then
        u109 = DeviceTier.GetDeviceMemoryTier()
    end

    return u109 or "unknown"
end

local function getPlatform() -- Line: 116; upvalues: isSpatial (val), UserInputService (val)
    if isSpatial() then
        return "VR"
    end

    local success, err = pcall(function() -- Line: 120; upvalues: UserInputService (upval)
        return UserInputService:GetPlatform()
    end)

    if success and err then
        return err.Name
    end

    return nil
end

return function(a1)
    -- Line: 129
    -- upvalues: HttpService (val), u109 (ref), DeviceTier (val), isSpatial (val), UserInputService (val)
    -- upvalues: FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (val), u95 (val), u98 (val), u102 (val)
    -- upvalues: u105 (val), JANKY_FRAME_BANDS (val), default (val), u38 (val), u65 (val), u79 (val), u50 (val)
    -- types: a1: table
    local success, err = pcall(function() -- Line: 141; upvalues: HttpService (upval), a1 (val)
        return HttpService:JSONDecode(a1.frameBucketsJson)
    end)

    if success and typeof(err) == "table" then
        local Name, v1, v2, v3, v4, v5, v6
        local v7 = {intervalName = a1.intervalName}

        if u109 == nil then
            u109 = DeviceTier.GetDeviceMemoryTier()
        end

        v7.mem_tier = u109 or "unknown"

        if not isSpatial() then
            local success_2, err_2 = pcall(function() -- Line: 120; upvalues: UserInputService (upval)
                return UserInputService:GetPlatform()
            end)
            Name = if not success_2 then nil else if not err_2 then nil else err_2.Name
        else
            Name = "VR"
        end

        if Name then
            v7.platform = Name
        end

        if a1.scrollType then
            v7.scroll_type = a1.scrollType
        end

        local scrollSeconds = if not FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels then
            nil
        else
            a1.scrollSeconds

        if scrollSeconds then
            v3 = if not (scrollSeconds > 0) then
                nil
            else
                if not a1.distanceScreens then nil else a1.distanceScreens / scrollSeconds

            if scrollSeconds <= 0 then
                v7.length_band = "unknown"
                v7.velocity_band = "unknown"
            elseif not v3 then
                v6 = u98
                v1 = u95

                for i, j in v1 do
                    if scrollSeconds < j then
                        v4 = v6[i]
                        v7.length_band = v4

                        if not v3 then
                            v4 = "unknown"
                        else
                            v6 = u105
                            v1 = u102

                            for k, n in v1 do
                                if v3 < n then
                                    v4 = v6[k]
                                    v7.velocity_band = v4
                                    v3 = 0
                                    v4 = 0
                                    v6 = nil
                                    v1 = nil

                                    for m, i5 in err, v6, v1 do
                                        if typeof(i5) == "number" and i5 > 0 then
                                            v3 = v3 + i5

                                            if JANKY_FRAME_BANDS[m] then
                                                v4 = v4 + i5
                                            end

                                            v2 = table.clone(v7)
                                            v2.bucket = m

                                            default:logRobloxTelemetryCounter(u38, i5, v2)
                                        end
                                    end

                                    if v3 == 0 then
                                        return
                                    end

                                    v5 = v4 / v3 * 100
                                    v6 = table.clone(v7)

                                    for i6, i7 in u65 do
                                        if v5 < i7 then
                                            v1 = u79[i6]
                                            v6.jank_band = v1

                                            default:logRobloxTelemetryCounter(u50, 1, v6)

                                            return
                                        end
                                    end

                                    v1 = u79[#u79]
                                    v6.jank_band = v1

                                    default:logRobloxTelemetryCounter(u50, 1, v6)

                                    return
                                end
                            end

                            v4 = v6[#v6]
                        end

                        v7.velocity_band = v4
                        v3 = 0
                        v4 = 0
                        v6 = nil
                        v1 = nil

                        for i8, i9 in err, v6, v1 do
                            if typeof(i9) == "number" and i9 > 0 then
                                v3 = v3 + i9

                                if JANKY_FRAME_BANDS[i8] then
                                    v4 = v4 + i9
                                end

                                v2 = table.clone(v7)
                                v2.bucket = i8

                                default:logRobloxTelemetryCounter(u38, i9, v2)
                            end
                        end

                        if v3 == 0 then
                            return
                        end

                        v5 = v4 / v3 * 100
                        v6 = table.clone(v7)

                        for i10, i11 in u65 do
                            if v5 < i11 then
                                v1 = u79[i10]
                                v6.jank_band = v1

                                default:logRobloxTelemetryCounter(u50, 1, v6)

                                return
                            end
                        end

                        v1 = u79[#u79]
                        v6.jank_band = v1

                        default:logRobloxTelemetryCounter(u50, 1, v6)

                        return
                    end
                end

                v4 = v6[#v6]
                v7.length_band = v4

                if not v3 then
                    v4 = "unknown"
                else
                    v6 = u105
                    v1 = u102

                    for i12, i13 in v1 do
                        if v3 < i13 then
                            v4 = v6[i12]
                            v7.velocity_band = v4
                            v3 = 0
                            v4 = 0
                            v6 = nil
                            v1 = nil

                            for i14, i15 in err, v6, v1 do
                                if typeof(i15) == "number" and i15 > 0 then
                                    v3 = v3 + i15

                                    if JANKY_FRAME_BANDS[i14] then
                                        v4 = v4 + i15
                                    end

                                    v2 = table.clone(v7)
                                    v2.bucket = i14

                                    default:logRobloxTelemetryCounter(u38, i15, v2)
                                end
                            end

                            if v3 == 0 then
                                return
                            end

                            v5 = v4 / v3 * 100
                            v6 = table.clone(v7)

                            for i16, i17 in u65 do
                                if v5 < i17 then
                                    v1 = u79[i16]
                                    v6.jank_band = v1

                                    default:logRobloxTelemetryCounter(u50, 1, v6)

                                    return
                                end
                            end

                            v1 = u79[#u79]
                            v6.jank_band = v1

                            default:logRobloxTelemetryCounter(u50, 1, v6)

                            return
                        end
                    end

                    v4 = v6[#v6]
                end

                v7.velocity_band = v4
            elseif not (v3 > 20) then
                v6 = u98
                v1 = u95

                for i18, i19 in v1 do
                    if scrollSeconds < i19 then
                        v4 = v6[i18]
                        v7.length_band = v4

                        if not v3 then
                            v4 = "unknown"
                        else
                            v6 = u105
                            v1 = u102

                            for i20, i21 in v1 do
                                if v3 < i21 then
                                    v4 = v6[i20]
                                    v7.velocity_band = v4
                                    v3 = 0
                                    v4 = 0
                                    v6 = nil
                                    v1 = nil

                                    for i22, i23 in err, v6, v1 do
                                        if typeof(i23) == "number" and i23 > 0 then
                                            v3 = v3 + i23

                                            if JANKY_FRAME_BANDS[i22] then
                                                v4 = v4 + i23
                                            end

                                            v2 = table.clone(v7)
                                            v2.bucket = i22

                                            default:logRobloxTelemetryCounter(u38, i23, v2)
                                        end
                                    end

                                    if v3 == 0 then
                                        return
                                    end

                                    v5 = v4 / v3 * 100
                                    v6 = table.clone(v7)

                                    for i24, i25 in u65 do
                                        if v5 < i25 then
                                            v1 = u79[i24]
                                            v6.jank_band = v1

                                            default:logRobloxTelemetryCounter(u50, 1, v6)

                                            return
                                        end
                                    end

                                    v1 = u79[#u79]
                                    v6.jank_band = v1

                                    default:logRobloxTelemetryCounter(u50, 1, v6)

                                    return
                                end
                            end

                            v4 = v6[#v6]
                        end

                        v7.velocity_band = v4
                        v3 = 0
                        v4 = 0
                        v6 = nil
                        v1 = nil

                        for i26, i27 in err, v6, v1 do
                            if typeof(i27) == "number" and i27 > 0 then
                                v3 = v3 + i27

                                if JANKY_FRAME_BANDS[i26] then
                                    v4 = v4 + i27
                                end

                                v2 = table.clone(v7)
                                v2.bucket = i26

                                default:logRobloxTelemetryCounter(u38, i27, v2)
                            end
                        end

                        if v3 == 0 then
                            return
                        end

                        v5 = v4 / v3 * 100
                        v6 = table.clone(v7)

                        for i28, i29 in u65 do
                            if v5 < i29 then
                                v1 = u79[i28]
                                v6.jank_band = v1

                                default:logRobloxTelemetryCounter(u50, 1, v6)

                                return
                            end
                        end

                        v1 = u79[#u79]
                        v6.jank_band = v1

                        default:logRobloxTelemetryCounter(u50, 1, v6)

                        return
                    end
                end

                v4 = v6[#v6]
                v7.length_band = v4

                if not v3 then
                    v4 = "unknown"
                else
                    v6 = u105
                    v1 = u102

                    for i30, i31 in v1 do
                        if v3 < i31 then
                            v4 = v6[i30]
                            v7.velocity_band = v4
                            v3 = 0
                            v4 = 0
                            v6 = nil
                            v1 = nil

                            for i32, i33 in err, v6, v1 do
                                if typeof(i33) == "number" and i33 > 0 then
                                    v3 = v3 + i33

                                    if JANKY_FRAME_BANDS[i32] then
                                        v4 = v4 + i33
                                    end

                                    v2 = table.clone(v7)
                                    v2.bucket = i32

                                    default:logRobloxTelemetryCounter(u38, i33, v2)
                                end
                            end

                            if v3 == 0 then
                                return
                            end

                            v5 = v4 / v3 * 100
                            v6 = table.clone(v7)

                            for i34, i35 in u65 do
                                if v5 < i35 then
                                    v1 = u79[i34]
                                    v6.jank_band = v1

                                    default:logRobloxTelemetryCounter(u50, 1, v6)

                                    return
                                end
                            end

                            v1 = u79[#u79]
                            v6.jank_band = v1

                            default:logRobloxTelemetryCounter(u50, 1, v6)

                            return
                        end
                    end

                    v4 = v6[#v6]
                end

                v7.velocity_band = v4
            else
                v7.length_band = "unknown"
                v7.velocity_band = "unknown"
            end
        end

        v3 = 0
        v4 = 0
        v6 = nil
        v1 = nil

        for i36, i37 in err, v6, v1 do
            if typeof(i37) == "number" and i37 > 0 then
                v3 = v3 + i37

                if JANKY_FRAME_BANDS[i36] then
                    v4 = v4 + i37
                end

                v2 = table.clone(v7)
                v2.bucket = i36

                default:logRobloxTelemetryCounter(u38, i37, v2)
            end
        end

        if v3 == 0 then
            return
        end

        v5 = v4 / v3 * 100
        v6 = table.clone(v7)

        for i38, i39 in u65 do
            if v5 < i39 then
                v1 = u79[i38]
                v6.jank_band = v1

                default:logRobloxTelemetryCounter(u50, 1, v6)

                return
            end
        end

        v1 = u79[#u79]
        v6.jank_band = v1

        default:logRobloxTelemetryCounter(u50, 1, v6)
    end
end