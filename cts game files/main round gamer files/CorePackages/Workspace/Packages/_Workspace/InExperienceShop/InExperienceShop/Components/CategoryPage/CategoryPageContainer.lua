-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.CategoryPage.CategoryPageContainer
-- Decompile time: 0.85 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local React = require(Parent.React)
local CategoryPageView = require(script.Parent.CategoryPageView)
local useCategoryPageViewModel = require(script.Parent.useCategoryPageViewModel)

return function(a1) -- Line: 10; upvalues: useCategoryPageViewModel (val), React (val), CategoryPageView (val)
    return React.createElement(CategoryPageView, (useCategoryPageViewModel(a1)))
end