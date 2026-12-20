-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.DeviceMeetsRequirementsForFAE
-- Decompile time: 3.48 ms

local Parent = (script:FindFirstAncestor("SocialExperiments")).Parent
local SystemInfoProtocol = require(Parent.SystemInfoProtocol).SystemInfoProtocol
local FFlagTestDeviceForFAEUpsell = require(script.Parent.FFlagTestDeviceForFAEUpsell)
local u20 = game:DefineFastString("FAEUpsellDeviceNamePipeDenyList", "")
local u26 = game:DefineFastString("FAEUpsellSystemVersionPipeDenyList", "")
local u27 = nil

return function()
    -- Line: 9
    -- upvalues: FFlagTestDeviceForFAEUpsell (val), u27 (ref), SystemInfoProtocol (val), u20 (val), u26 (val)
    if not FFlagTestDeviceForFAEUpsell then
        return true
    end

    if u27 ~= nil then
        return u27
    end

    local success, err = pcall(function()
        -- Line: 16
        -- upvalues: SystemInfoProtocol (upval), u20 (upval), u27 (upval), u26 (upval)
        local v1 = {
            SystemInfoProtocol.InfoNames.DEVICE_NAME,
            SystemInfoProtocol.InfoNames.SYSTEM_VERSION,
            SystemInfoProtocol.InfoNames.BASE_OS,
        }
        local v2 = SystemInfoProtocol.default:getSystemInfo(v1)
        local v3 = v2.deviceName or "Unknown"

        if typeof(v3) == "string" then
            for i in u20:gmatch("([^|]+)") do
                if (v3:lower()):find((i:lower())) then
                    u27 = false
                    return u27
                end
            end
        end

        local v4 = (v2.baseOs or "UnknownOS") .. ":" .. (v2.systemVersion or "UnknownVersion")

        if typeof(v4) == "string" then
            for j in u26:gmatch("([^|]+)") do
                if (v4:lower()):find((j:lower())) then
                    u27 = false
                    return u27
                end
            end
        end

        u27 = true

        return u27
    end)

    if success then
        return err
    end

    return true
end