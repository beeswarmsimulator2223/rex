-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.LuckyRecommendationExperimentation
-- Decompile time: 8.97 ms

local Parent = script:FindFirstAncestor("SocialExperiments").Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local SharedFlags = require(Parent.SharedFlags)
local u18 = game:DefineFastString("FStringLuckyRecommendationExpLayer", "Party.Coordination.ExperienceJoin3")
local u24 = game:DefineFastString("LuckyRecommendationEnableVariant", "enableLuckyRecommendation")
local FFlagForceEnableLuckyRecommendation = SharedFlags.FFlagForceEnableLuckyRecommendation
local FFlagEnableLuckyRecommendationExperimentation = SharedFlags.FFlagEnableLuckyRecommendationExperimentation

local function getIsUserInTreatment(a1)
    -- Line: 15
    -- upvalues: ExperimentCacheManager (val), u18 (val)
    -- types: a1: string
    local v1 = ExperimentCacheManager.default:getLayerVariables(u18)

    if v1 and v1[a1] ~= nil then
        return v1[a1]
    end

    return false
end

return {
    getLuckyRecommendationEnabled = function()
        -- Line: 25
        -- upvalues: FFlagForceEnableLuckyRecommendation (val), FFlagEnableLuckyRecommendationExperimentation (val)
        -- upvalues: u24 (val), ExperimentCacheManager (val), u18 (val)
        local v1 = FFlagForceEnableLuckyRecommendation

        if not v1 then
            v1 = FFlagEnableLuckyRecommendationExperimentation

            if v1 then
                local v2 = ExperimentCacheManager.default:getLayerVariables(u18)

                if v2 and v2[u24] ~= nil then
                    return v2[u24]
                end

                v1 = false
            end
        end

        return v1
    end,
    logExposure = function()
        -- Line: 30
        -- upvalues: FFlagForceEnableLuckyRecommendation (val), FFlagEnableLuckyRecommendationExperimentation (val)
        -- upvalues: ExperimentCacheManager (val), u18 (val)
        if not FFlagForceEnableLuckyRecommendation
            and FFlagEnableLuckyRecommendationExperimentation
            and ExperimentCacheManager.default:getLayerVariables(u18) ~= nil then
            ExperimentCacheManager.default:logLayerExposure(u18)
        end
    end,
}