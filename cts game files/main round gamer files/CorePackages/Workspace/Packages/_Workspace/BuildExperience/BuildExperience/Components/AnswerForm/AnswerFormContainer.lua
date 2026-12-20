-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.AnswerForm.AnswerFormContainer
-- Decompile time: 2.73 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local AnswerFormView = require(script.Parent.AnswerFormView)
local useAnswerFormViewModel = require(script.Parent.useAnswerFormViewModel)

return function(a1) -- Line: 10; upvalues: useAnswerFormViewModel (val), React (val), AnswerFormView (val)
    local v1 = useAnswerFormViewModel(a1)

    if v1 == nil then
        return nil
    end

    return React.createElement(AnswerFormView, v1)
end