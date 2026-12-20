-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.OdpVerification.PersonaInquiryService
-- Decompile time: 2.24 ms

local EngineFeature = game:GetEngineFeature("FacialAgeEstimationServiceAvailable")
local FacialAgeEstimationService = if not EngineFeature then
    nil
else
    game:GetService("FacialAgeEstimationService")
local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local Promise = require(Parent.Promise)
local FFlagAmpV2WizardVerificationDiagnostics = require(AmpV2Wizard.FFlagAmpV2WizardVerificationDiagnostics)

return {
    isAvailable = function() -- Line: 31; upvalues: EngineFeature (val), FacialAgeEstimationService (val)
        return EngineFeature and FacialAgeEstimationService:IsAvailable()
    end,
    startInquiry = function(a1)
        -- Line: 35
        -- upvalues: Promise (val), FacialAgeEstimationService (val), FFlagAmpV2WizardVerificationDiagnostics (val)
        -- types: a1: string
        return Promise.new(function(a1_2, a2)
            -- Line: 36
            -- upvalues: FacialAgeEstimationService (upval), a1 (val), FFlagAmpV2WizardVerificationDiagnostics (upval)
            local success, err = pcall(function()
                -- Line: 37
                -- upvalues: FacialAgeEstimationService (upval), a1 (upval)
                return FacialAgeEstimationService:InquiryAsync({inquiryId = a1})
            end)

            if not success then
                a2(err)
                return
            end

            if FFlagAmpV2WizardVerificationDiagnostics then
                a1_2({resultType = err.resultType, debugMessage = err.debugMessage})
                return
            end

            a1_2(err.resultType)
        end)
    end,
}