-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.ResultsList.CatalogViewRecycler.CatalogViewRecyclerContainer
-- Decompile time: 0.84 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local RecycledFeed = require(Parent.AvatarExperienceUIKit.RecycledFeed)
local useCatalogViewRecyclerViewModel = require(script.Parent.useCatalogViewRecyclerViewModel)

return function(a1) -- Line: 12; upvalues: useCatalogViewRecyclerViewModel (val), React (val), RecycledFeed (val)
    return React.createElement(RecycledFeed, (useCatalogViewRecyclerViewModel(a1)))
end