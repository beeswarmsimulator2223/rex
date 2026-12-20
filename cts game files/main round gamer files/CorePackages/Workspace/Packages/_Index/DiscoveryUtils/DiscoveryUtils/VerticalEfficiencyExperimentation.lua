-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryUtils.DiscoveryUtils.VerticalEfficiencyExperimentation
-- Decompile time: 1.11 ms

local Parent = (script:FindFirstAncestor("DiscoveryUtils")).Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("LuaAppVerticalEfficiencyExpLayer", "PlayerApp.HomePage.UX")

local function getIsUserInTreatmentAndSendExposureLog(a1)
    -- Line: 12
    -- upvalues: u15 (val), ExperimentCacheManager (val)
    -- types: a1: string
    local v1 = ExperimentCacheManager.default:getLayerVariables(u15, true)

    if v1 and v1[a1] ~= nil then
        ExperimentCacheManager.default:sendCustomExposureLog(u15)
        return v1[a1]
    end

    return false
end

return {
    getIsProfileMovedToTopBar = function() -- Line: 24; upvalues: u15 (val), ExperimentCacheManager (val)
        local v1 = ExperimentCacheManager.default:getLayerVariables(u15, true)

        if v1 and v1.IsProfileMovedToTopBar ~= nil then
            ExperimentCacheManager.default:sendCustomExposureLog(u15)
            return v1.IsProfileMovedToTopBar
        end

        return false
    end,
}