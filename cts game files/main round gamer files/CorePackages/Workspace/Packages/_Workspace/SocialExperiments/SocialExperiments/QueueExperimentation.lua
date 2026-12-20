-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.QueueExperimentation
-- Decompile time: 7.84 ms

local Parent = (script:FindFirstAncestor("SocialExperiments")).Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("FStringQueueExpLayer", "Party.Coordination.ExperienceJoin")
local u21 = game:DefineFastString("QueueEnableAutoJoinNewServerVariant", "enableAutoJoinNewServer")
local u27 = game:DefineFastString("QueueEnableJoinNewServerVariant", "enableJoinNewServerButton")
local u33 = game:DefineFastFlag("ForceEnableQueueAutoJoinNewServer2", false)
local u39 = game:DefineFastFlag("ForceEnableQueueJoinNewServerButton2", false)
local EngineFeature = game:DefineFastFlag("EnableQueueExperimentation2", false)

if EngineFeature then
    EngineFeature = game:GetEngineFeature("PlaceJoinStateEnabled")
end

local function getIsUserInTreatment(a1)
    -- Line: 17
    -- upvalues: ExperimentCacheManager (val), u15 (val)
    -- types: a1: string
    local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

    if v1 and v1[a1] ~= nil then
        return v1[a1]
    end

    return false
end

return {
    getIsJoinNewServerButtonEnabled = function()
        -- Line: 32
        -- upvalues: u39 (val), EngineFeature (val), u27 (val), ExperimentCacheManager (val), u15 (val)
        local v1 = u39

        if not v1 then
            v1 = EngineFeature

            if v1 then
                local v2 = ExperimentCacheManager.default:getLayerVariables(u15)

                if v2 and v2[u27] ~= nil then
                    return v2[u27]
                end

                v1 = false
            end
        end

        return v1
    end,
    getIsAutoJoinNewServerEnabled = function()
        -- Line: 27
        -- upvalues: u33 (val), EngineFeature (val), u21 (val), ExperimentCacheManager (val), u15 (val)
        local v1 = u33

        if not v1 then
            v1 = EngineFeature

            if v1 then
                local v2 = ExperimentCacheManager.default:getLayerVariables(u15)

                if v2 and v2[u21] ~= nil then
                    return v2[u21]
                end

                v1 = false
            end
        end

        return v1
    end,
    isInExperiment = function() -- Line: 37; upvalues: EngineFeature (val), ExperimentCacheManager (val), u15 (val)
        if EngineFeature then
            return ExperimentCacheManager.default:getLayerVariables(u15) ~= nil
        end

        return false
    end,
    logExposure = function() -- Line: 45; upvalues: EngineFeature (val), ExperimentCacheManager (val), u15 (val)
        if EngineFeature and ExperimentCacheManager.default:getLayerVariables(u15) ~= nil then
            ExperimentCacheManager.default:logLayerExposure(u15)
        end
    end,
}