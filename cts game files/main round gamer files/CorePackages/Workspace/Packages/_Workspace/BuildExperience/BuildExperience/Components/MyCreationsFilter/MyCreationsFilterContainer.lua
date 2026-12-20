-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MyCreationsFilter.MyCreationsFilterContainer
-- Decompile time: 0.63 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local MyCreationsFilterView = require(script.Parent.MyCreationsFilterView)
local useMyCreationsFilterViewModel = require(script.Parent.useMyCreationsFilterViewModel)

return function(a1)
    -- Line: 13
    -- upvalues: useMyCreationsFilterViewModel (val), React (val), MyCreationsFilterView (val)
    return React.createElement(MyCreationsFilterView, (useMyCreationsFilterViewModel(a1)))
end