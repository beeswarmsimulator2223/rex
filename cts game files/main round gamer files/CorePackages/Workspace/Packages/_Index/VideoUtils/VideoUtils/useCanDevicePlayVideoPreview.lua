-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.useCanDevicePlayVideoPreview
-- Decompile time: 19.56 ms

local TelemetryService = game:GetService("TelemetryService")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local React = require(Parent.React)
local LoggingProtocol = require(Parent.LoggingProtocol)
local reportWarning = require(Parent.DiscoveryAnalytics).Points.reportWarning
local SystemInfoProtocol = require(Parent.SystemInfoProtocol).SystemInfoProtocol
local VideoBlockingHelpers = require(VideoUtils.VideoBlockingHelpers)
local VideoBlockingTelemetryConfig = VideoBlockingHelpers.VideoBlockingTelemetryConfig
local u30 = nil

local function getSystemInfoLazy()
    -- Line: 24
    -- upvalues: u30 (ref), SystemInfoProtocol (val), reportWarning (val), LoggingProtocol (val)
    if u30 then
        return u30
    end

    local v1 = {}
    local success, err = pcall(function() -- Line: 35; upvalues: SystemInfoProtocol (upval)
        local v1 = SystemInfoProtocol.default:getSystemInfo({
            SystemInfoProtocol.InfoNames.MANUFACTURER,
            SystemInfoProtocol.InfoNames.DEVICE_NAME,
            SystemInfoProtocol.InfoNames.MAX_MEMORY,
        })
        return {
            manufacturer = v1.manufacturer,
            deviceName = v1.deviceName,
            maxMemory = v1.maxMemory,
        }
    end)

    if not success then
        reportWarning(LoggingProtocol.default, "EdpVideoPreviewBlocking", (("Error retrieving device info for video preview blocking check: %*"):format(err)))
    else
        v1 = err
    end

    u30 = v1

    return v1
end

return function(a1, a2, a3)
    -- Line: 77
    -- upvalues: React (val), getSystemInfoLazy (val), VideoBlockingHelpers (val), SystemInfoProtocol (val)
    -- upvalues: reportWarning (val), LoggingProtocol (val), TelemetryService (val), VideoBlockingTelemetryConfig (val)
    -- types: a1: table, a2: string, a3: string
    local u7 = React.useMemo(
        function() -- Line: 83; upvalues: getSystemInfoLazy (upval)
            return (getSystemInfoLazy())
        end,
        {}
    )
    local useMemo_2 = React.useMemo
    local v1 = {a1.enableManufacturerDeny, a1.manufacturerDenyList, u7.manufacturer}
    local u15 = useMemo_2(
        function() -- Line: 87; upvalues: a1 (val), VideoBlockingHelpers (upval), u7 (val)
            if a1.enableManufacturerDeny and a1.manufacturerDenyList then
                return VideoBlockingHelpers.isInPipeDenyList(u7.manufacturer, a1.manufacturerDenyList)
            end

            return false
        end,
        v1
    )
    local useMemo_3 = React.useMemo
    local v2 = {a1.enableDeviceDeny, a1.deviceDenyList, u7.deviceName}
    local u23 = useMemo_3(
        function() -- Line: 94; upvalues: a1 (val), VideoBlockingHelpers (upval), u7 (val)
            if a1.enableDeviceDeny and a1.deviceDenyList then
                return VideoBlockingHelpers.isInPipeDenyList(u7.deviceName, a1.deviceDenyList)
            end

            return false
        end,
        v2
    )
    local useMemo_4 = React.useMemo
    local v3 = {a1.enableMaxMemoryDeny, a1.maxMemoryThresholdMb, u7.maxMemory}
    local u31 = useMemo_4(
        function() -- Line: 101; upvalues: a1 (val), u7 (val)
            if not a1.enableMaxMemoryDeny then
                return false
            end

            local v1 = a1.maxMemoryThresholdMb or -1

            if v1 > 0 and typeof(u7.maxMemory) == "string" then
                local v2 = tonumber((u7.maxMemory:match("(%d+)")))

                if v2 and v2 < v1 then
                    return true
                end
            end

            return false
        end,
        v3
    )

    return (React.useCallback(
        function()
            -- Line: 118
            -- upvalues: a1 (val), SystemInfoProtocol (upval), reportWarning (upval), LoggingProtocol (upval)
            -- upvalues: TelemetryService (upval), VideoBlockingTelemetryConfig (upval), a3 (val), a2 (val), u15 (val)
            -- upvalues: u23 (val), u31 (val)
            local v1 = false
            local u1 = nil

            if a1.enableAvailableRamDeny
                and a1.availableRamThresholdMb
                and 0 < a1.availableRamThresholdMb then
                local success, err = pcall(function()
                    -- Line: 127
                    -- upvalues: SystemInfoProtocol (upval), u1 (ref), a1 (upval)
                    local v1 = SystemInfoProtocol.default:getSystemInfo({SystemInfoProtocol.InfoNames.AVAIL_RAM})

                    if typeof(v1.availRAM) == "string" then
                        u1 = tonumber(v1.availRAM)

                        if u1 and u1 < a1.availableRamThresholdMb then
                            return true
                        end
                    end

                    return false
                end)

                if not success then
                    reportWarning(LoggingProtocol.default, "EdpVideoPreviewBlocking", (("Error retrieving available RAM for video preview blocking check: %*"):format(err)))
                else
                    v1 = err
                end
            end

            local v2 = TelemetryService
            local v3 = {
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddOsInfo,
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                },
                customFields = {
                    pageContext = a3,
                    universeId = a2,
                    isBlockedByManufacturer = if not a1.enableManufacturerDeny then nil else u15,
                    isBlockedByDevice = if not a1.enableDeviceDeny then nil else u23,
                    isBlockedByMaxMemory = if not a1.enableMaxMemoryDeny then nil else u31,
                    isBlockedByAvailableRam = if not a1.enableAvailableRamDeny then nil else v1,
                    availableRam = if not a1.enableAvailableRamDeny then nil else u1,
                },
            }

            v2:LogEvent(VideoBlockingTelemetryConfig, v3)

            return not (a1.enableManufacturerDeny and u15
                or a1.enableDeviceDeny and u23
                    or a1.enableMaxMemoryDeny and u31 or a1.enableAvailableRamDeny and v1)
        end,
        {
            a1.enableManufacturerDeny,
            a1.enableDeviceDeny,
            a1.enableMaxMemoryDeny,
            a1.enableAvailableRamDeny,
            a1.availableRamThresholdMb,
            u15,
            u23,
            u31,
            a2,
            a3,
        }
    ))
end