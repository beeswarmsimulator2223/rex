-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.CatalogItemCarouselSort.CatalogItemCarouselSortContainer
-- Decompile time: 0.76 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local React = require(Parent.React)
local CatalogItemCarouselSortView = require(script.Parent.CatalogItemCarouselSortView)
local useCatalogItemCarouselSortViewModel = require(script.Parent.useCatalogItemCarouselSortViewModel)

return React.forwardRef(function(a1, a2)
    -- Line: 19
    -- upvalues: useCatalogItemCarouselSortViewModel (val), React (val), CatalogItemCarouselSortView (val)
    return React.createElement(CatalogItemCarouselSortView, (useCatalogItemCarouselSortViewModel(a1, a2)))
end)