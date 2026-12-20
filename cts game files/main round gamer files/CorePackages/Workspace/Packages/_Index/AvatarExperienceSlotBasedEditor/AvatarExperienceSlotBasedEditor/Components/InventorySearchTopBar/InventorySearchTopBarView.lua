-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.InventorySearchTopBar.InventorySearchTopBarView
-- Decompile time: 0.62 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local SearchBar = (require(Parent.AvatarExperienceSearch)).Components.SearchBar

return function(a1) -- Line: 17; upvalues: React (val), View (val), SearchBar (val); types: a1: table
    return React.createElement(
        View,
        {tag = "col align-y-center size-full padding-x-small"},
        {
            SearchBar = React.createElement(
                SearchBar,
                {
                    showCancelButton = true,
                    useTopBarInputBackground = true,
                    text = a1.query,
                    onFocus = a1.onFocus,
                    onClear = a1.onClear,
                    onCancel = a1.onCancel,
                    ref = a1.searchBarRef,
                }
            ),
        }
    )
end