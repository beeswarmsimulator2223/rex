-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.GeneratedTextFeedback.GeneratedTextFeedbackContainer
-- Decompile time: 0.91 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local React = require(Parent.React)
local GeneratedTextFeedbackView = require(script.Parent.GeneratedTextFeedbackView)
local useGeneratedTextFeedbackViewModel = require(script.Parent.useGeneratedTextFeedbackViewModel)

return function(a1)
    -- Line: 16
    -- upvalues: useGeneratedTextFeedbackViewModel (val), React (val), GeneratedTextFeedbackView (val)
    return React.createElement(GeneratedTextFeedbackView, (useGeneratedTextFeedbackViewModel(a1)))
end