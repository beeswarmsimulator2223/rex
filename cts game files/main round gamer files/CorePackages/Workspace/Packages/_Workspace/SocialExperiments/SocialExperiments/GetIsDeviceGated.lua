-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.GetIsDeviceGated
-- Decompile time: 2.87 ms

local SocialExperiments = script:FindFirstAncestor("SocialExperiments")
local Parent = SocialExperiments.Parent
local SystemInfoProtocol = require(Parent.SystemInfoProtocol).SystemInfoProtocol

require(SocialExperiments.DeviceGateFeature)

local u13 = {}
local u14 = {}

return function(a1) -- Line: 18; upvalues: u13 (val), u14 (val), SystemInfoProtocol (val); types: a1: table
    if u13[a1.featureName] == nil then
        u13[a1.featureName] = a1.enabled
    end

    if not u13[a1.featureName] then
        u14[a1.featureName] = false
    elseif u14[a1.featureName] == nil then
        pcall(function() -- Line: 25; upvalues: SystemInfoProtocol (upval), a1 (val), u14 (upval)
            local v1 = {
                SystemInfoProtocol.InfoNames.DEVICE_NAME,
                SystemInfoProtocol.InfoNames.SYSTEM_VERSION,
                SystemInfoProtocol.InfoNames.BASE_OS,
            }
            local v2 = SystemInfoProtocol.default:getSystemInfo(v1)
            local v3 = v2.deviceName or "UnknownDeviceName"

            if typeof(v3) == "string" then
                for i in a1.deviceNameBlackListString:gmatch("([^|]+)") do
                    if (v3:lower()):find((i:lower())) then
                        u14[a1.featureName] = true
                        return u14[a1.featureName]
                    end
                end
            end

            local v4 = v2.baseOs or "UnknownOS"
            local v5 = v2.systemVersion or "UnknownVersion"

            if typeof(v4) == "string" and typeof(v5) == "string" then
                local v6 = v4 .. ":" .. v5

                for j in a1.osVersionBlackListString:gmatch("([^|]+)") do
                    if (v6:lower()):find((j:lower())) then
                        u14[a1.featureName] = true
                        return u14[a1.featureName]
                    end
                end
            end

            u14[a1.featureName] = false

            return u14[a1.featureName]
        end)

        if u14[a1.featureName] == nil then
            u14[a1.featureName] = false
        end
    end

    return u14[a1.featureName]
end