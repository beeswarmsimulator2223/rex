-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.resolveWidgetListWindowSize
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local DeviceTier = require(Parent.Devices).DeviceTier
local u15 = game:DefineFastInt("AXWidgetListWindowSizeLow", 5)
local u21 = game:DefineFastInt("AXWidgetListWindowSizeMid", 8)
local u27 = game:DefineFastInt("AXWidgetListWindowSizeHigh", 11)

return function(a1) -- Line: 26; upvalues: DeviceTier (val), u15 (val), u21 (val), u27 (val); types: a1: number
    local v1 = DeviceTier.GetDeviceMemoryTier()

    if v1 == "LowEnd" then
        return u15
    end

    if v1 == "MidTier" then
        return u21
    end

    if v1 == "HighEnd" then
        return u27
    end

    return a1
end