-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.PeoplePickerHeader.PeoplePickerHeaderContainer
-- Decompile time: 1.30 ms

local Parent = (script:FindFirstAncestor("ShareSheet")).Parent
local React = require(Parent.React)
local PeoplePickerHeaderView = require(script.Parent.PeoplePickerHeaderView)
local usePeoplePickerHeaderViewModel = require(script.Parent.usePeoplePickerHeaderViewModel)

return function(a1)
    -- Line: 11
    -- upvalues: usePeoplePickerHeaderViewModel (val), React (val), PeoplePickerHeaderView (val)
    return React.createElement(PeoplePickerHeaderView, (usePeoplePickerHeaderViewModel(a1)))
end