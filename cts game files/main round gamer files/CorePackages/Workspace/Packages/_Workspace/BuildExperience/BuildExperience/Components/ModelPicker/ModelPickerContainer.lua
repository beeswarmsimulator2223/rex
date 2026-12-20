-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ModelPicker.ModelPickerContainer
-- Decompile time: 1.16 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)

require(script.Parent.ModelPickerTypes)

local ModelPickerView = require(script.Parent.ModelPickerView)
local useModelPickerViewModel = require(script.Parent.useModelPickerViewModel)

return function(a1) -- Line: 9; upvalues: useModelPickerViewModel (val), React (val), ModelPickerView (val)
    return React.createElement(ModelPickerView, (useModelPickerViewModel(a1)))
end