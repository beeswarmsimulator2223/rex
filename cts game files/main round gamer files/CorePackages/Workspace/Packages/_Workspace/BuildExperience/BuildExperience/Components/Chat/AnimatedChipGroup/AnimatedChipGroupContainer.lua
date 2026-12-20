-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.AnimatedChipGroup.AnimatedChipGroupContainer
-- Decompile time: 0.75 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local AnimatedChipGroupView = require(script.Parent.AnimatedChipGroupView)
local useAnimatedChipGroupViewModel = require(script.Parent.useAnimatedChipGroupViewModel)

return function(a1)
    -- Line: 11
    -- upvalues: useAnimatedChipGroupViewModel (val), React (val), AnimatedChipGroupView (val)
    return React.createElement(AnimatedChipGroupView, (useAnimatedChipGroupViewModel(a1)))
end