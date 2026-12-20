-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.ScheduledSquadsListExperimentation
-- Decompile time: 7.64 ms

local Parent = (script:FindFirstAncestor("SocialExperiments")).Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("ScheduledSquadsListExpLayer", "")
local u21 = game:DefineFastString("ScheduledSquadsListChatLandingScreenEntrypointVariant", "enableTopBarEntrypoint")
local u27 = game:DefineFastFlag("EnableScheduledSquadsListExperimentation_dev", false)
local u33 = game:DefineFastFlag("EnableScheduledSquadsTopBarEntrypoint_dev", false)

local function getIsUserInTreatment(a1)
    -- Line: 15
    -- upvalues: ExperimentCacheManager (val), u15 (val)
    -- types: a1: string
    local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

    if v1 and v1[a1] ~= nil then
        return v1[a1]
    end

    return false
end

return {
    getIsTopBarEntrypointEnabled = function() -- Line: 25; upvalues: u33 (val), u27 (val), u21 (val), ExperimentCacheManager (val), u15 (val)
        local v1 = u33

        if not v1 then
            v1 = u27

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
    logExposure = function() -- Line: 33; upvalues: u27 (val), ExperimentCacheManager (val), u15 (val)
        if u27 and ExperimentCacheManager.default:getLayerVariables(u15) ~= nil then
            ExperimentCacheManager.default:logLayerExposure(u15)
        end
    end,
}