-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SystemInfoProtocol.SystemInfoProtocol.SystemInfoProtocol
-- Decompile time: 2.37 ms

local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local t = require(Parent.t)

require(script.Parent.SystemInfoProtocolTypes)

local u15 = {}
u15.GET_SYSTEM_INFO_DESCRIPTOR = {fid = MessageBus.getMessageId("SystemInfo", "getSystemInfo"), validateParams = t.table}
u15.InfoNames = {
    MANUFACTURER = "manufacturer",
    DEVICE_NAME = "deviceName",
    MAX_MEMORY = "maxMemory",
    MAX_RESOLUTION = "maxResolution",
    BASE_OS = "baseOs",
    SYSTEM_VERSION = "systemVersion",
    APP_VERSION = "appVersion",
    CPU_MAKE = "cpuMake",
    IS_64BIT = "is64bit",
    CPU_LOGICAL_COUNT = "cpuLogicalCount",
    CPU_CORE_COUNT = "cpuCoreCount",
    CPU_PHYS_COUNT = "cpuPhysCount",
    CPU_SPEED = "cpuSpeed",
    GPU = "GPU",
    AVAIL_RAM = "availRAM",
    NETWORK_TYPE = "networkType",
    BATTERY_LEVEL = "batteryLevel",
    THERMAL_STATUS = "thermalStatus",
}
u15.ALL_INFO_NAMES = {
    u15.InfoNames.MANUFACTURER,
    u15.InfoNames.DEVICE_NAME,
    u15.InfoNames.MAX_MEMORY,
    u15.InfoNames.MAX_RESOLUTION,
    u15.InfoNames.BASE_OS,
    u15.InfoNames.SYSTEM_VERSION,
    u15.InfoNames.APP_VERSION,
    u15.InfoNames.CPU_MAKE,
    u15.InfoNames.IS_64BIT,
    u15.InfoNames.CPU_LOGICAL_COUNT,
    u15.InfoNames.CPU_CORE_COUNT,
    u15.InfoNames.CPU_PHYS_COUNT,
    u15.InfoNames.CPU_SPEED,
    u15.InfoNames.GPU,
    u15.InfoNames.AVAIL_RAM,
    u15.InfoNames.NETWORK_TYPE,
}

if game:GetEngineFeature("NewSystemInfoFeaturesEnabled") then
    table.insert(u15.ALL_INFO_NAMES, u15.InfoNames.BATTERY_LEVEL)
    table.insert(u15.ALL_INFO_NAMES, u15.InfoNames.THERMAL_STATUS)
end

u15.__index = u15

function u15.new(a1) -- Line: 76; upvalues: MessageBus (val), u15 (val)
    return (setmetatable(
        {messageBus = a1 or MessageBus},
        u15
    ))
end

function u15.getSystemInfo(a1, a2) -- Line: 97
    return a1.messageBus.call(a1.GET_SYSTEM_INFO_DESCRIPTOR, a2)
end

u15.default = u15.new()

return u15