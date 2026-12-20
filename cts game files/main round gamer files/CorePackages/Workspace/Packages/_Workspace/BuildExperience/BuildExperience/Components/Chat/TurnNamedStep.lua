-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.TurnNamedStep
-- Decompile time: 0.73 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
require(Parent.React)

local useTurnNamedStepViewModel = require(script.Parent.useTurnNamedStepViewModel)

return function(a1) -- Line: 12; upvalues: useTurnNamedStepViewModel (val)
    useTurnNamedStepViewModel(a1)
    return nil
end