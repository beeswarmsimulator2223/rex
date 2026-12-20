-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.AnswersCardContainer
-- Decompile time: 1.49 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local AnswersCardView = require(script.Parent.AnswersCardView)
local useAnswersCardViewModel = require(script.Parent.useAnswersCardViewModel)

return function(a1) -- Line: 10; upvalues: useAnswersCardViewModel (val), React (val), AnswersCardView (val)
    return React.createElement(AnswersCardView, (useAnswersCardViewModel(a1)))
end