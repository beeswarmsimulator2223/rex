-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InteractionFeedback.InteractionFeedback.FeedbackManagerInjectionContextProvider
-- Decompile time: 0.71 ms

local Parent = script:FindFirstAncestor("InteractionFeedback").Parent
local FeedbackManagerInjectionContext = require(Parent.UIBlox).Core.Control.FeedbackManagerInjectionContext
local React = require(Parent.React)
local useTriggerFeedback = require(script.Parent.useTriggerFeedback)

return function(a1) -- Line: 7; upvalues: useTriggerFeedback (val), React (val), FeedbackManagerInjectionContext (val)
    return React.createElement(
        FeedbackManagerInjectionContext.Provider,
        {value = useTriggerFeedback()},
        a1.children
    )
end