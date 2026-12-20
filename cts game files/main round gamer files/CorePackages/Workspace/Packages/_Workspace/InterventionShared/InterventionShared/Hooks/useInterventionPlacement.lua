-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Hooks.useInterventionPlacement
-- Decompile time: 0.62 ms

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local InterventionPlacement = require(InterventionShared.Contexts.InterventionPlacement)
local React = require(Parent.React)

return function() -- Line: 7; upvalues: React (val), InterventionPlacement (val)
    return React.useContext(InterventionPlacement)
end