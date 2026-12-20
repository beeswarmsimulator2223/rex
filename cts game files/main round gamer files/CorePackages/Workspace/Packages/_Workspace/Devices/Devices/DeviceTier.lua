-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Devices.Devices.DeviceTier
-- Decompile time: 2.67 ms

local u5 = game:DefineFastInt("ReactLowEndMemoryCutoff", 3500)
local u11 = game:DefineFastInt("ReactHighEndMemoryCutoff", 7500)
local Parent = (script:FindFirstAncestor("Devices")).Parent
local SystemInfoProtocol = require(Parent.SystemInfoProtocol).SystemInfoProtocol

return {
    GetDeviceMemoryTier = function() -- Line: 27; upvalues: SystemInfoProtocol (val), u5 (val), u11 (val)
        local success, err = pcall(function() -- Line: 28; upvalues: SystemInfoProtocol (upval)
            return SystemInfoProtocol.default:getSystemInfo({SystemInfoProtocol.InfoNames.MAX_MEMORY})
        end)

        if success and typeof(err) == "table" then
            local v1 = tonumber(err[SystemInfoProtocol.InfoNames.MAX_MEMORY])

            if not v1 then
                return nil
            end

            if v1 <= u5 then
                return "LowEnd"
            end

            if u11 <= v1 then
                return "HighEnd"
            end

            return "MidTier"
        end

        return nil
    end,
}