-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.CollectionLayoutStore.CollectionLayoutStoreContext
-- Decompile time: 0.30 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local React = require(Parent.React)

require(CollectionViews.CollectionViewTypes)

return React.createContext(nil)