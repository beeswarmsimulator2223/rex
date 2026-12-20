-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.buildHomeSystemContextFeatures
-- Decompile time: 1.18 ms

local Parent = (script:FindFirstAncestor("Home")).Parent
local AddSystemInfoToArgs = require(Parent.DiscoveryUtils).AddSystemInfoToArgs
local u10 = {
    cpuCores = "cpucore",
    deviceManufacturer = "manufacturer",
    if64Bit = "if_64bit",
    maxMemory = "deviceram",
    systemVersion = "osversion",
    networkType = "networktype",
    cpuMake = "cpu_make",
    cpuSpeed = "cpu_speed",
    GPU = "gpu_adapter",
    availRAM = "avail_ram",
}

return function() -- Line: 31; upvalues: AddSystemInfoToArgs (val), u10 (val)
    local v1
    local v2 = {}

    AddSystemInfoToArgs(v2)

    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in u10, v4, v5 do
        v1 = v2[i]

        if v1 ~= nil and v1 ~= "" then
            v3[j] = (tostring(v1))
        end
    end

    local maxResolution = v2.maxResolution

    if typeof(maxResolution) == "string" then
        v4, v5 = string.match(maxResolution, "^(%d+)x(%d+)$")

        if v4 and v5 then
            v3.screenwidth = v4
            v3.screenheight = v5
        end
    end

    return v3
end