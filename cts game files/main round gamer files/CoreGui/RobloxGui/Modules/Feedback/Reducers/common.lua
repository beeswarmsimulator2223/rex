-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Reducers.common
-- Decompile time: 2.26 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local IncrementFeedbackSubmissionAttempts = require(Parent.Actions.IncrementFeedbackSubmissionAttempts)
local ShowHelpModal = require(Parent.Actions.ShowHelpModal)
local ShowOnboardingModal = require(Parent.Actions.ShowOnboardingModal)
local SetSourceLanguageName = require(Parent.Actions.SetSourceLanguageName)
local createReducer = Rodux.createReducer
local v1 = {}

v1[IncrementFeedbackSubmissionAttempts.name] = function(a1, a2) -- Line: 22; upvalues: Cryo (val); types: a2: table
    return Cryo.Dictionary.join(
        a1,
        {numFeedbackSubmissionAttempts = a2.numFeedbackSubmissionAttempts}
    )
end

v1[ShowHelpModal.name] = function(a1, a2) -- Line: 27; upvalues: Cryo (val); types: a2: table
    return Cryo.Dictionary.join(
        a1,
        {showHelpModal = a2.helpModalVisible}
    )
end

v1[ShowOnboardingModal.name] = function(a1, a2) -- Line: 32; upvalues: Cryo (val); types: a2: table
    return Cryo.Dictionary.join(
        a1,
        {showOnboardingModal = a2.onboardingModalVisible}
    )
end

v1[SetSourceLanguageName.name] = function(a1, a2) -- Line: 37; upvalues: Cryo (val); types: a2: table
    return Cryo.Dictionary.join(
        a1,
        {sourceLanguageName = a2.sourceLanguageName}
    )
end

return createReducer(
    {showHelpModal = false, showOnboardingModal = true, sourceLanguageName = ""},
    v1
)