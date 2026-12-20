-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.refreshPublishEligibility
-- Decompile time: 0.93 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local ExperienceGuidelines = require(Parent.DataHydration.ExperienceGuidelines)
local ExperienceQuestionnaire = require(Parent.DataHydration.ExperienceQuestionnaire)
local UniverseActivation = require(Parent.DataHydration.UniverseActivation)

return function(a1)
    -- Line: 8
    -- upvalues: ExperienceGuidelines (val), UniverseActivation (val), ExperienceQuestionnaire (val)
    -- types: a1: number
    local v1 = ExperienceGuidelines.getExperienceGuidelinesStore()
    local v2 = UniverseActivation.getUniverseActivationStore()

    v1.refreshDetailedGuidelines(a1):catch(function() -- Line: 11
    end)

    v2.refreshEligibility(a1):catch(function() -- Line: 14
    end)

    ExperienceQuestionnaire.getExperienceQuestionnaireStore().fetchEligibility(a1)
end