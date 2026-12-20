-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.PeoplePicker.PeoplePickerHeader.usePeoplePickerHeaderViewModel
-- Decompile time: 2.25 ms

local Parent = (script:FindFirstAncestor("ShareSheet")).Parent
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(script.Parent.PeoplePickerHeaderView)

return function(a1) -- Line: 18; upvalues: useLocalization (val); types: a1: table
    return {
        goBack = a1.goBack,
        onQueryChanged = a1.setQuery,
        query = a1.query,
        searchPlaceholder = (useLocalization({searchPlaceholder = "CommonUI.Controls.Action.Search"})).searchPlaceholder,
    }
end