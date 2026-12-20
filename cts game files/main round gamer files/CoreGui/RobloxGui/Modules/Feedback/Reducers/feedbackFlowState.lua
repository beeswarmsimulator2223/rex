-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Reducers.feedbackFlowState
-- Decompile time: 1.33 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local SetFeedbackFlowState = require(Parent.Actions.SetFeedbackFlowState)
local SetFeedbackReason = require(Parent.Actions.SetFeedbackReason)
local createReducer = Rodux.createReducer
local v1 = {feedbackReason = 0, feedbackFlowState = Constants.State.Default}
local v2 = {}

v2[SetFeedbackFlowState.name] = function(a1, a2) -- Line: 21; upvalues: Cryo (val); types: a2: table
    return Cryo.Dictionary.join(
        a1,
        {feedbackFlowState = a2.feedbackFlowState}
    )
end

v2[SetFeedbackReason.name] = function(a1, a2) -- Line: 26; upvalues: Cryo (val); types: a2: table
    return Cryo.Dictionary.join(
        a1,
        {feedbackReason = a2.feedbackReason}
    )
end

return createReducer(v1, v2)