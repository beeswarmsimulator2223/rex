-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.TurnStepCounter
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
require(Parent.React)

local useTurnStepCounterViewModel = require(script.Parent.useTurnStepCounterViewModel)

return function(a1) -- Line: 12; upvalues: useTurnStepCounterViewModel (val)
    useTurnStepCounterViewModel(a1)
    return nil
end