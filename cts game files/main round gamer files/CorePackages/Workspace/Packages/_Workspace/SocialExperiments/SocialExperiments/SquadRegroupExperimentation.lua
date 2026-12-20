-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.SquadRegroupExperimentation
-- Decompile time: 2.21 ms

local Parent = script:FindFirstAncestor("SocialExperiments").Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local SharedFlags = require(Parent.SharedFlags)
local u18 = game:DefineFastString("FStringSquadRegroupExpLayer", "Party.Coordination.UnifyCoplay")
local u24 = game:DefineFastString("SquadEnableRegroupVariant", "enableSquadRegroup")
local FFlagForceEnableSquadRegroup = SharedFlags.FFlagForceEnableSquadRegroup
local FFlagEnableSquadRegroupExperimentation = SharedFlags.FFlagEnableSquadRegroupExperimentation

local function getIsUserInTreatment(a1)
    -- Line: 14
    -- upvalues: ExperimentCacheManager (val), u18 (val)
    -- types: a1: string
    local v1 = ExperimentCacheManager.default:getLayerVariables(u18)

    if v1 and v1[a1] ~= nil then
        return v1[a1]
    end

    return false
end

return {
    getSquadRegroupEnabled = function()
        -- Line: 24
        -- upvalues: FFlagForceEnableSquadRegroup (val), FFlagEnableSquadRegroupExperimentation (val), u24 (val)
        -- upvalues: ExperimentCacheManager (val), u18 (val)
        local v1 = FFlagForceEnableSquadRegroup

        if not v1 then
            v1 = FFlagEnableSquadRegroupExperimentation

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
        -- Line: 29
        -- upvalues: FFlagForceEnableSquadRegroup (val), FFlagEnableSquadRegroupExperimentation (val)
        -- upvalues: ExperimentCacheManager (val), u18 (val)
        if not FFlagForceEnableSquadRegroup
            and FFlagEnableSquadRegroupExperimentation
            and ExperimentCacheManager.default:getLayerVariables(u18) ~= nil then
            ExperimentCacheManager.default:logLayerExposure(u18)
        end
    end,
}