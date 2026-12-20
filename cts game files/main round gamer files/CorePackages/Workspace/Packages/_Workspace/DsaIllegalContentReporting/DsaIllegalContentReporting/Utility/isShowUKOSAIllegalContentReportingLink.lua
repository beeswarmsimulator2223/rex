-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DsaIllegalContentReporting.DsaIllegalContentReporting.Utility.isShowUKOSAIllegalContentReportingLink
-- Decompile time: 1.73 ms

local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local u10 = false

task.spawn(function() -- Line: 12; upvalues: Players (val), LocalizationService (val), u10 (ref)
    local LocalPlayer = Players.LocalPlayer

    while not LocalPlayer do
        Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

        LocalPlayer = Players.LocalPlayer
    end

    local success, err = pcall(LocalizationService.GetCountryRegionForPlayerAsync, LocalizationService, LocalPlayer)

    if not success then
        return
    end

    if err == "GB" then
        u10 = true
    end
end)

return function() -- Line: 31; upvalues: u10 (ref)
    return u10
end