-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildExperienceCompositionStyleSheet
-- Decompile time: 0.90 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local AppComposition = require(Parent.AppComposition)
local React = require(Parent.React)
local CompositionStyleSheet = AppComposition.CompositionStyleSheet

return function() -- Line: 9; upvalues: CompositionStyleSheet (val), React (val)
    if CompositionStyleSheet then
        return (React.createElement(CompositionStyleSheet))
    end

    return nil
end