-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.BiometricChallenge.PersonaLiveness.PersonaLivenessServiceWrapper
-- Decompile time: 2.82 ms

local Parent = (script:FindFirstAncestor("GenericChallenges")).Parent
local Promise = require(Parent.Promise)
local EngineFeature = game:GetEngineFeature("FacialAgeEstimationServiceAvailable")
local FacialAgeEstimationService = if not EngineFeature then
    nil
else
    game:GetService("FacialAgeEstimationService")

return {
    isAvailable = function() -- Line: 13; upvalues: EngineFeature (val), FacialAgeEstimationService (val)
        return EngineFeature and FacialAgeEstimationService:IsAvailable()
    end,
    startFlow = function(a1, a2)
        -- Line: 16
        -- upvalues: Promise (val), FacialAgeEstimationService (val)
        -- types: a1: string, a2: string?
        return Promise.new(function(a1_2, a2_2)
            -- Line: 17
            -- upvalues: FacialAgeEstimationService (upval), a1 (val), a2 (val)
            local success, err = pcall(function()
                -- Line: 18
                -- upvalues: FacialAgeEstimationService (upval), a1 (upval), a2 (upval)
                return FacialAgeEstimationService:InquiryAsync({inquiryId = a1, sessionToken = a2})
            end)

            if not success then
                a2_2(err)
                return
            end

            local resultType = err.resultType

            if resultType == Enum.FacialAgeEstimationResultType.Complete then
                a1_2(a1)
                return
            end

            if resultType == Enum.FacialAgeEstimationResultType.Cancel then
                a2_2({resultType = resultType})
                return
            end

            if resultType == Enum.FacialAgeEstimationResultType.Error then
                a2_2({resultType = resultType})
            end
        end)
    end,
}