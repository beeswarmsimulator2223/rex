-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DsaIllegalContentReporting.DsaIllegalContentReporting.Utility.isShowEUDSAIllegalContentReportingLink
-- Decompile time: 3.53 ms

local DsaIllegalContentReporting = script:FindFirstAncestor("DsaIllegalContentReporting")
local Parent = DsaIllegalContentReporting.Parent
local Constants = require(DsaIllegalContentReporting.Utility.Constants)
local SharedFlags = require(Parent.SharedFlags)
local isInDSAFeaturesOverrideList = require(DsaIllegalContentReporting.Utility.isInDSAFeaturesOverrideList)
local GetFFlagDSAIllegalContentReporting = SharedFlags.GetFFlagDSAIllegalContentReporting
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local u28 = false

if GetFFlagDSAIllegalContentReporting() then
    task.spawn(function() -- Line: 18; upvalues: Players (val), LocalizationService (val), Constants (val), u28 (ref)
        local LocalPlayer = Players.LocalPlayer

        while not LocalPlayer do
            Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

            LocalPlayer = Players.LocalPlayer
        end

        local success, err = pcall(LocalizationService.GetCountryRegionForPlayerAsync, LocalizationService, LocalPlayer)

        if not success then
            return
        end

        for i, v in ipairs(Constants.ELIGIBLE_COUNTRY_REGION_CODES) do
            if err == v then
                u28 = true
                return
            end
        end
    end)
end

function isShowEUDSAIllegalContentReportingLink()
    -- Line: 41
    -- upvalues: isInDSAFeaturesOverrideList (val), GetFFlagDSAIllegalContentReporting (val), u28 (ref)
    if isInDSAFeaturesOverrideList() then
        return true
    end

    return GetFFlagDSAIllegalContentReporting() and u28
end

return isShowEUDSAIllegalContentReportingLink