-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.ContentMaturityUtils
-- Decompile time: 1.20 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local UniverseActivation = require(Parent.DataHydration.UniverseActivation)

local function getEligibility(a1) -- Line: 5; upvalues: UniverseActivation (val); types: a1: number
    return UniverseActivation.getUniverseActivationStore().getAndFetchEligibility(a1).data()
end

return {
    isSealBroken = function(a1) -- Line: 9; upvalues: UniverseActivation (val); types: a1: number
        local v1 = UniverseActivation.getUniverseActivationStore().getAndFetchEligibility(a1).data()
        local v2 = false

        if v1 ~= nil then
            v2 = v1.provisionalRatingAllowed ~= true
        end

        return v2
    end,
    isContentUnrated = function(a1) -- Line: 14; upvalues: UniverseActivation (val); types: a1: number
        local v1 = UniverseActivation.getUniverseActivationStore().getAndFetchEligibility(a1).data()
        local v2 = false

        if v1 ~= nil then
            v2 = v1.maturityRated ~= true
        end

        return v2
    end,
}