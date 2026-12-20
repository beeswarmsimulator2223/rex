-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.SearchInput.SearchInputContainer
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local React = require(Parent.React)
local SearchInputView = require(script.Parent.SearchInputView)
local useSearchInputViewModel = require(script.Parent.useSearchInputViewModel)

return function(a1) -- Line: 10; upvalues: useSearchInputViewModel (val), React (val), SearchInputView (val)
    return React.createElement(SearchInputView, (useSearchInputViewModel(a1)))
end