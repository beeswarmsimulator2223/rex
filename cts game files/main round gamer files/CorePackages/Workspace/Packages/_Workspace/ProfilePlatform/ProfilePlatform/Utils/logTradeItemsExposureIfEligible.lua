-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Utils.logTradeItemsExposureIfEligible
-- Decompile time: 1.21 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local FFlagProfileTradeItemsExposureLogging = require(ProfilePlatform.Flags.FFlagProfileTradeItemsExposureLogging)
local FStringProfileTradeItemsIxpLayer = require(ProfilePlatform.Flags.FStringProfileTradeItemsIxpLayer)

return function(a1)
    -- Line: 15
    -- upvalues: FFlagProfileTradeItemsExposureLogging (val), FStringProfileTradeItemsIxpLayer (val)
    -- types: a1: table
    if not FFlagProfileTradeItemsExposureLogging
        or (tostring(a1.profileId)) == tostring(a1.localUserId) then
        return
    end

    if a1.localHasPaidTradingAccess and a1.otherHasPaidTradingAccess then
        local u10 = FStringProfileTradeItemsIxpLayer

        if u10 == "" then
            return
        end

        local ixpService = a1.ixpService

        if ixpService == nil then
            if not game:GetEngineFeature("EnableLogFlagLinkedUserLayerExposure") then
                return
            end

            ixpService = game:GetService("IXPService")
        end

        assert(ixpService ~= nil, "IXPService is required to log layer exposure")

        local u31 = ixpService
        pcall(function() -- Line: 43; upvalues: u31 (val), u10 (val)
            u31:LogFlagLinkedUserLayerExposure(u10)
        end)
    end
end