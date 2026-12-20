-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.SquadCoordinationUIChangesExperimentation
-- Decompile time: 2.10 ms

local Parent = (script:FindFirstAncestor("SocialExperiments")).Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("SquadCoordinationUiExperimentLayer", "Party.Coordination.UI")
local u21 = game:DefineFastString("SquadEnablePartyCoordinationUiVariant", "enablePartyCoordinationUi")
local u27 = game:DefineFastFlag("ForceEnablePartyCoordinationUiChanges3", false)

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
    getPartyCoordinationUiChangesEnabled = function() -- Line: 22; upvalues: u27 (val), u21 (val), ExperimentCacheManager (val), u15 (val)
        local v1 = u27

        if not v1 then
            local v2 = ExperimentCacheManager.default:getLayerVariables(u15)

            if v2 and v2[u21] ~= nil then
                return v2[u21]
            end

            v1 = false
        end

        return v1
    end,
    logExposure = function() -- Line: 27; upvalues: ExperimentCacheManager (val), u15 (val)
        if ExperimentCacheManager.default:getLayerVariables(u15) ~= nil then
            ExperimentCacheManager.default:logLayerExposure(u15)
        end
    end,
}