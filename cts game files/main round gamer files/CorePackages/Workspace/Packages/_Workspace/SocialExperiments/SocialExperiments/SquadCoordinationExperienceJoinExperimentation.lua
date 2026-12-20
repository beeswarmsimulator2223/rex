-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.SquadCoordinationExperienceJoinExperimentation
-- Decompile time: 2.75 ms

local Parent = (script:FindFirstAncestor("SocialExperiments")).Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("SquadCoordinationExperienceJoinExperimentLayer", "Party.Coordination.ExperienceJoin")
local u21 = game:DefineFastFlag("IsSquadCoordinationExperienceJoinExperimentExposureEnabled", false)
local u27 = game:DefineFastFlag("IsSquadLobbySessionEnabled", false)

local function getIsUserInTreatment(a1)
    -- Line: 12
    -- upvalues: ExperimentCacheManager (val), u15 (val)
    -- types: a1: string
    local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

    if v1 and v1[a1] ~= nil then
        return v1[a1]
    end

    return false
end

return {
    getIsSquadLobbySessionEnabled = function() -- Line: 23; upvalues: u27 (val)
        return u27
    end,
    getShouldOpenSLPFromExpPickerEnabled = function() -- Line: 27; upvalues: ExperimentCacheManager (val), u15 (val)
        local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

        if v1 and v1.ShouldOpenSLPFromExpPickerEnabled ~= nil then
            return v1.ShouldOpenSLPFromExpPickerEnabled
        end

        return false
    end,
    getShouldShowFTUXOnExpPickerEnabled = function() -- Line: 31; upvalues: ExperimentCacheManager (val), u15 (val)
        local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

        if v1 and v1.ShouldShowFTUXOnExpPickerEnabled ~= nil then
            return v1.ShouldShowFTUXOnExpPickerEnabled
        end

        return false
    end,
    getIsSearchIconOnExpPickerEnabled = function() -- Line: 35; upvalues: ExperimentCacheManager (val), u15 (val)
        local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

        if v1 and v1.IsSearchIconOnExpPickerEnabled ~= nil then
            return v1.IsSearchIconOnExpPickerEnabled
        end

        return false
    end,
    getIsNewTooltipCopyEnabled = function() -- Line: 39; upvalues: ExperimentCacheManager (val), u15 (val)
        local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

        if v1 and v1.IsNewTooltipCopyEnabled ~= nil then
            return v1.IsNewTooltipCopyEnabled
        end

        return false
    end,
    logExposure = function() -- Line: 43; upvalues: u21 (val), ExperimentCacheManager (val), u15 (val)
        if u21 and ExperimentCacheManager.default:getLayerVariables(u15) ~= nil then
            ExperimentCacheManager.default:logLayerExposure(u15)
        end
    end,
}