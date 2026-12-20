-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InteractionFeedback.InteractionFeedback
-- Decompile time: 0.73 ms

local InteractionFeedbackContext = require(script.InteractionFeedbackContext)
local useTriggerFeedback = require(script.useTriggerFeedback)
local FeedbackManagerInjectionContextProvider = require(script.FeedbackManagerInjectionContextProvider)

return {
    InteractionFeedbackContext = InteractionFeedbackContext,
    useTriggerFeedback = useTriggerFeedback,
    withTriggerFeedback = require(script.withTriggerFeedback),
    FeedbackManagerInjectionContextProvider = FeedbackManagerInjectionContextProvider,
    ["jest.config"] = script["jest.config"],
}