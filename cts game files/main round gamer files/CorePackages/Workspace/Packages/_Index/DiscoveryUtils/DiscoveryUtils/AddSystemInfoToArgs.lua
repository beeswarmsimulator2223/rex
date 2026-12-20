-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.AddSystemInfoToArgs
-- Decompile time: 1.45 ms

local Parent = script:FindFirstAncestor("DiscoveryUtils").Parent
local SystemInfoProtocol = require(Parent.SystemInfoProtocol).SystemInfoProtocol
local ArgCheck = require(Parent.ArgCheck)
local u13 = {
    [SystemInfoProtocol.InfoNames.MANUFACTURER] = "deviceManufacturer",
    [SystemInfoProtocol.InfoNames.BASE_OS] = "operatingSystemVersion",
    [SystemInfoProtocol.InfoNames.IS_64BIT] = "if64Bit",
    [SystemInfoProtocol.InfoNames.CPU_CORE_COUNT] = "cpuCores",
}

return function(a1, a2)
    -- Line: 16
    -- upvalues: SystemInfoProtocol (val), u13 (val), ArgCheck (val)
    -- types: a1: table, a2: table?
    local ALL_INFO_NAMES = if not a2 then SystemInfoProtocol.ALL_INFO_NAMES else a2
    local success, err = pcall(function() -- Line: 19; upvalues: SystemInfoProtocol (upval), ALL_INFO_NAMES (val)
        return SystemInfoProtocol.default:getSystemInfo(ALL_INFO_NAMES)
    end)

    if success and typeof(err) == "table" then
        local v1
        local v2 = a1

        for k, v in pairs(err) do
            v1 = u13[k] or k
            ArgCheck.assert(v2[v1] == nil, "Field '" .. (tostring(v1)) .. "' already exists in argument table!  Will be overwritten.")

            v2[v1] = v
        end
    end
end