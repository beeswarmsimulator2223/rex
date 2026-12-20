-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DsaIllegalContentReporting.DsaIllegalContentReporting.Utility.getTakeItDownReportLinkVisibility
-- Decompile time: 2.09 ms

local Parent = (script:FindFirstAncestor("DsaIllegalContentReporting")).Parent
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local FFlagAddTakeItDownReportLinkToSurfaces = require(Parent.SharedFlags).FFlagAddTakeItDownReportLinkToSurfaces
local u25 = game:DefineFastString("CountriesWithTakeItDownReport", "US")
local u26 = false

if FFlagAddTakeItDownReportLinkToSurfaces then
    task.spawn(function() -- Line: 18; upvalues: Players (val), LocalizationService (val), u25 (val), u26 (ref)
        local LocalPlayer = Players.LocalPlayer

        while not LocalPlayer do
            Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

            LocalPlayer = Players.LocalPlayer
        end

        local success, err = pcall(LocalizationService.GetCountryRegionForPlayerAsync, LocalizationService, LocalPlayer)

        if not success then
            return
        end

        for i, v in ipairs((u25:split(","))) do
            if err == v then
                u26 = true
                return
            end
        end
    end)
end

return function() -- Line: 42; upvalues: FFlagAddTakeItDownReportLinkToSurfaces (val), u26 (ref)
    return FFlagAddTakeItDownReportLinkToSurfaces and u26
end