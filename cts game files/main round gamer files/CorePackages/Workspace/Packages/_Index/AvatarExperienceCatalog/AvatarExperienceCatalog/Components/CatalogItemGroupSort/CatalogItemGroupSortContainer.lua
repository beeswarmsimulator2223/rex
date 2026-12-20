-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.CatalogItemGroupSort.CatalogItemGroupSortContainer
-- Decompile time: 0.58 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local React = require(Parent.React)
local CatalogItemGroupSortView = require(script.Parent.CatalogItemGroupSortView)
local useCatalogItemGroupSortViewModel = require(script.Parent.useCatalogItemGroupSortViewModel)

return React.forwardRef(function(a1, a2)
    -- Line: 21
    -- upvalues: useCatalogItemGroupSortViewModel (val), React (val), CatalogItemGroupSortView (val)
    local v1 = table.clone((useCatalogItemGroupSortViewModel(a1)))
    v1.ref = a2

    return React.createElement(CatalogItemGroupSortView, v1)
end)