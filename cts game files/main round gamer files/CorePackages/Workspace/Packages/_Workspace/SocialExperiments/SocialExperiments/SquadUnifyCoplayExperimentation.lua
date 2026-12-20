-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialExperiments.SocialExperiments.SquadUnifyCoplayExperimentation
-- Decompile time: 8.09 ms

local Parent = script:FindFirstAncestor("SocialExperiments").Parent
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local u15 = game:DefineFastString("SquadsUnifyCoplayExpLayer", "Party.Formation.Create.PartyNudge")
local u21 = game:DefineFastString("SquadsUnifyCoplayOneOnOnePartyCreationVariant", "enableOneOnOnePartyCreation")
local u27 = game:DefineFastString("SquadsUnifyCoplayMultiInvitePartyCreationVariant", "enableMultiInvitePartyCreation")
local u33 = game:DefineFastFlag("EnableSquadsUnifyCoplayOneOnOnePartyCreation_dev", false)
local u39 = game:DefineFastFlag("EnableSquadsUnifyCoplayMultiInvitePartyCreation_dev", false)
local u45 = game:DefineFastFlag("EnableSquadsUnifyCoplayExperimentation_dev", false)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled

local function getIsUserInTreatment(a1)
    -- Line: 20
    -- upvalues: ExperimentCacheManager (val), u15 (val)
    -- types: a1: string
    local v1 = ExperimentCacheManager.default:getLayerVariables(u15)

    if v1 and v1[a1] ~= nil then
        return v1[a1]
    end

    return false
end

return {
    getOneOnOnePartyCreationEnabled = function()
        -- Line: 30
        -- upvalues: u33 (val), u45 (val), u21 (val), ExperimentCacheManager (val), u15 (val)
        -- upvalues: GetFFlagIsSquadEnabled (val)
        local v1 = u33

        if not v1 then
            v1 = u45

            if v1 then
                local v2 = ExperimentCacheManager.default:getLayerVariables(u15)
                v1 = (if not v2 then false else if v2[u21] == nil then false else v2[u21])
                    and GetFFlagIsSquadEnabled()
            end
        end

        return v1
    end,
    getMultiInvitePartyCreationEnabled = function()
        -- Line: 39
        -- upvalues: u39 (val), u45 (val), u27 (val), ExperimentCacheManager (val), u15 (val)
        -- upvalues: GetFFlagIsSquadEnabled (val)
        local v1 = u39

        if not v1 then
            v1 = u45

            if v1 then
                local v2 = ExperimentCacheManager.default:getLayerVariables(u15)
                v1 = (if not v2 then false else if v2[u27] == nil then false else v2[u27])
                    and GetFFlagIsSquadEnabled()
            end
        end

        return v1
    end,
    logExposure = function() -- Line: 48; upvalues: u45 (val), ExperimentCacheManager (val), u15 (val)
        if u45 and ExperimentCacheManager.default:getLayerVariables(u15) ~= nil then
            ExperimentCacheManager.default:logLayerExposure(u15)
        end
    end,
}