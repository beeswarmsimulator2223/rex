-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.isAudioPlaybackAllowedForDevice
-- Decompile time: 1.63 ms

local Parent = script:FindFirstAncestor("MediaGallery").Parent
local SystemInfoProtocol = require(Parent.SystemInfoProtocol).SystemInfoProtocol
local FStringLuaAppEdpAudioManufacturerDenyList = (require(Parent.SharedFlags)).FStringLuaAppEdpAudioManufacturerDenyList
local u14 = nil

return function()
    -- Line: 11
    -- upvalues: u14 (ref), SystemInfoProtocol (val), FStringLuaAppEdpAudioManufacturerDenyList (val)
    if u14 ~= nil then
        return u14
    end

    u14 = true
    pcall(function()
        -- Line: 18
        -- upvalues: SystemInfoProtocol (upval), FStringLuaAppEdpAudioManufacturerDenyList (upval), u14 (upval)
        local v1 = SystemInfoProtocol.default:getSystemInfo({SystemInfoProtocol.InfoNames.MANUFACTURER})

        if typeof(v1.manufacturer) == "string" then
            for i in FStringLuaAppEdpAudioManufacturerDenyList:gmatch("(%w+)") do
                if typeof(i) == "string"
                    and (string.lower(i)) == string.lower(v1.manufacturer) then
                    u14 = false
                end
            end
        end
    end)

    return u14
end