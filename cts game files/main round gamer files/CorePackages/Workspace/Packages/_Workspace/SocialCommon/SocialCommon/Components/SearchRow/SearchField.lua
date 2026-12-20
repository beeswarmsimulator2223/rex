-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.SearchRow.SearchField
-- Decompile time: 1.16 ms

local Parent = (script:FindFirstAncestor("SocialCommon")).Parent
local React = require(Parent.React)
local SearchFieldView = require(script.Parent.SearchFieldView)
local useSearchFieldViewModel = require(script.Parent.useSearchFieldViewModel)

return function(a1) -- Line: 10; upvalues: useSearchFieldViewModel (val), React (val), SearchFieldView (val)
    return React.createElement(SearchFieldView, (useSearchFieldViewModel(a1)))
end