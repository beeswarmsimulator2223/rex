-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DsaIllegalContentReporting.DsaIllegalContentReporting.Utility.isShowGenericIllegalContentReportingLink
-- Decompile time: 2.76 ms

local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local u15 = game:DefineFastFlag("EnableGenericIllegalContentReporting3", false)
local u21 = game:DefineFastString("CountriesWithGenericIllegalContentReporting2", "AT,BE,BG,CY,CZ,DE,DK,EE,ES,FI,FR,GR,HR,HU,IE,IT,LT,LU,LV,MT,NL,PL,PT,RO,SE,SI,SK,GB,AU")
local u22 = false

if u15 then
    task.spawn(function() -- Line: 18; upvalues: Players (val), LocalizationService (val), u21 (val), u22 (ref)
        local LocalPlayer = Players.LocalPlayer

        while not LocalPlayer do
            Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

            LocalPlayer = Players.LocalPlayer
        end

        local success, err = pcall(LocalizationService.GetCountryRegionForPlayerAsync, LocalizationService, LocalPlayer)

        if not success then
            return
        end

        for i, v in ipairs((u21:split(","))) do
            if err == v then
                u22 = true
                return
            end
        end
    end)
end

return function() -- Line: 42; upvalues: u15 (val), u22 (ref)
    return u15 and u22
end