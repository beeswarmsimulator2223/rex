-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEnableConsoleExpControlsIXP
-- Decompile time: 2.67 ms

local AppStorageService = game:GetService("AppStorageService")
local v1 = game:DefineFastFlag("EnableConsoleExpControlsIXP684", false)
local success, err = pcall(function() -- Line: 12; upvalues: AppStorageService (val)
    return AppStorageService:GetItem("ExperienceMenuVersion")
end)

if not success then
    return false
end

if err ~= "hamburger" and err ~= "submenu" then
    return false
end

return v1